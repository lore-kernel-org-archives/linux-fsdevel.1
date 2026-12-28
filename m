Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.221.207.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498034;
	b=glSwsviid0Kj4J1pphsnN7Jv2S1q3yaynr+s+GdfgBZLXNdBFzNY510VpWPB5A2sY7r6
	 yDNNUo/i4Y7qQuYTOS9WQwVf3oqvf9EMtuxXdOvolJXFBpAxCymR2GrRrZfCEkGnHsWT6
	 iUEbyavYLKTaVBFhYkfcW1jcIsO93Kc7OnRO9vKt9DGXxKMAfHnnckc3EEZgmlewa/QKU
	 GJ4HSvOkDn6dk3PbdXt5Nvbi1mtxwJKDjpmlSKBHlgJ+A3b9I8A1wD5hLi3Qta+w2GfjL
	 UsnuR7UTlk09TekZRmkNyecDx6HPRmvr+nmWwB0BTdxEyW847iN1EnwKBl1UWJBXWaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498034;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=j4pXHRQbp7CWLmwzR15uDEOH1wFaQnsO+L8r+at0myg=;
	b=f9Q2Sqf+cGYEhzyBgIkscAjfsoS1IHGx0cc5qoeaz9z03sJptWHx7aR2ltDv6+vqGh8W
	 NBQoJtfRU9N/VYl9KKZBeafhscI+gRpwHeStzg3K7ZGxAW9Iz4VrWvKK31Y6hqaYTJ6Fb
	 9cf7aC+DRQO7v5FLY55zsc0I9tcKRfhAgLxTXe/Hbp4Uh5RXk+LOmujZCO/0ksEdlUTnl
	 cJYDmNFBxyL9no91fe3iviZFomxLXEOVlvyXj/bS/iW7VRLod0FoOxL6CVKi4/8S3aX9Z
	 yhBrKRGT8OoiogwWK/QMjyGB2cpECUQtI67zeoxodtBD/cH+b2WAjMohsJ4mEM0LkPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=7el.us;
	spf=pass smtp.mailfrom=7el.us;
	arc=none smtp.remote-ip=162.221.207.43
Received: from bc (unknown [162.221.207.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A85606A31F
	for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 22:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51A85606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=7el.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=7el.us
Received: from localhost (localhost [127.0.0.1])
  (uid 1001)
  by bc with local
  id 0000000000040056.000000006B32E6EB.0026F2BA; Mon, 28 Dec 2026 22:47:07 +0000
Date: Mon, 28 Dec 2026 22:47:07 +0000
From: Troy Benjegerdes <troy@7el.us>
To: David Howells <dhowells@redhat.com>,
  Marc Dionne <marc.dionne@auristor.com>
Cc: linux-afs@lists.infradead.org, linux-fsdevel@vger.kernel.org
Subject: [BUG] afs: ERR_PTR dereference in afs_put_addrlist() when
 afs_vl_lookup_addrs() fails in afs_lookup_server()
Message-ID: <azLm6zi6owylMaDc@false>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Summary
=======

When afs_vl_lookup_addrs() returns an ERR_PTR() error during server creation
in afs_lookup_server(), `alist` is not reset to NULL before jumping to
`create_failed:` -> `out:`. `out:` unconditionally calls
afs_put_addrlist(alist, ...), which only checks `if (!alist)` and dereferences
the error pointer (`alist->debug_id`), causing a kernel oops (and leaving the
calling task killed with IRQs disabled).

Affected Kernels
================

Reproduced identically on both:
- 6.12.122+deb13-amd64 (Debian 6.12.122-1)
- 7.3.8+deb13-amd64 (Debian 7.3.8-1~bpo13+1)
- Also present in current upstream fs/afs/server.c and fs/afs/addr_list.c.

Root Cause Analysis
===================

In fs/afs/server.c (afs_lookup_server()):

	if (creating) {
		alist = afs_vl_lookup_addrs(server, key);
		if (IS_ERR(alist)) {
			ret = PTR_ERR(alist);
			goto create_failed;   /* <-- alist still holds ERR_PTR(ret) */
		}

		ret = afs_fs_probe_fileserver(cell->net, server, alist, key);
		if (ret)
			goto create_failed;

		clear_and_wake_up_bit(AFS_SERVER_FL_CREATING, &server->flags);
	}

out:
	afs_put_addrlist(alist, afs_alist_trace_put_server_create);

`create_failed:` jumps to `out:` without clearing `alist`, passing ERR_PTR(ret)
directly into afs_put_addrlist() (fs/afs/addr_list.c):

void afs_put_addrlist(struct afs_addr_list *alist, enum afs_alist_trace reason)
{
	...
	if (!alist)
		return;
	debug_id = alist->debug_id;   /* <-- crashes here */

In our reproducer, the VL server aborts VL.GetAddrsU (opcode 533) with
RXGEN_OPCODE (-455), which translates to -ENOTSUPP (-524, 0xfffffffffffffdf4).
Passing RDI = 0xfffffffffffffdf4 into afs_put_addrlist() faults reading
alist->debug_id at 0x18(%rdi) (CR2 = 0xfffffffffffffe0c).

This triggers for any failure returned by afs_vl_lookup_addrs(), not only
RXGEN_OPCODE (e.g. network errors, -ERESTARTSYS, or any VL abort).

Suggested Fix
=============

Reset `alist = NULL;` when `IS_ERR(alist)` before jumping to `create_failed:`
in fs/afs/server.c:

--- a/fs/afs/server.c
+++ b/fs/afs/server.c
@@ -229,6 +229,7 @@ struct afs_server *afs_lookup_server(struct afs_cell *cell, struct key *key,
 		alist = afs_vl_lookup_addrs(server, key);
 		if (IS_ERR(alist)) {
 			ret = PTR_ERR(alist);
+			alist = NULL;
 			goto create_failed;
 		}

(Alternatively or additionally, checking `if (IS_ERR_OR_NULL(alist))` in
afs_put_addrlist() would harden other callers as well.)

Reproducer
==========

1. Run an AF_RXRPC VL server on [::1]:7003 (VL_SERVICE = 52) that:
   - Replies to VL.GetCapabilities (opcode 65537) with 1 capability word (0)
     without upgrading to YFS_VL_SERVICE.
   - Replies to VL.GetEntryByNameU (opcode 527) for "root.cell" with a valid
     afs_uvldbentry__xdr referencing 1 RW server UUID
     (AFS_VLSF_RWVOL | AFS_VLSF_UUID).
   - Aborts VL.GetAddrsU (opcode 533) with RXGEN_OPCODE (-455).
2. In a QEMU guest with rxrpc and kafs loaded and dns_resolver returning
   [::1]:7003 for afsdb:test.cell:
       mount -t afs none /afs -o dyn
       echo "add test.cell [::1]" > /proc/fs/afs/cells
       ls -la /afs/test.cell
3. The kernel immediately oopses in afs_put_addrlist().

Kernel Oops Log (7.3.8+deb13-amd64)
===================================

BUG: unable to handle page fault for address: fffffffffffffe0c
#PF: supervisor read access in kernel mode
#PF: error_code(0x0000) - not-present page
PGD 1de2d067 P4D 1de2d067 PUD 1de2f067 PMD 0 
Oops: Oops: 0000 [#1] SMP NOPTI
CPU: 0 UID: 0 PID: 111 Comm: ls Not tainted 7.3.8+deb13-amd64 #1 PREEMPT(lazy)  Debian 7.3.8-1~bpo13+1 
Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:afs_put_addrlist+0x27/0xe0 [kafs]
Code: 90 90 90 0f 1f 40 d6 0f 1f 44 00 00 48 85 ff 0f 84 ae 00 00 00 41 57 41 56 41 55 41 54 41 89 f4 55 bd ff ff ff ff 53 48 89 fb <44> 8b 7f 18 48 8d 7f 10 f0 0f c1 6b 10 83 fd 01 74 21 85 ed 0f 8e
RSP: 0018:ffffd02ac05ff810 EFLAGS: 00010282
RAX: 0000000000000001 RBX: fffffffffffffdf4 RCX: 0000000000000000
RDX: 000000000000000d RSI: 0000000000000009 RDI: fffffffffffffdf4
RBP: 00000000ffffffff R08: fffffffffffffdf4 R09: 0000000000000001
R10: 0000000000000000 R11: 0000000000000000 R12: 0000000000000009
R13: ffff8ca0c2798e00 R14: ffff8ca0c2798f28 R15: 00000000fffffdf4
FS:  000000001a6ed440(0000) GS:ffff8ca150eb1000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: fffffffffffffe0c CR3: 0000000003ac7000 CR4: 00000000000006f0
Call Trace:
 <TASK>
 afs_lookup_server+0x3de/0x620 [kafs]
 afs_alloc_server_list+0x228/0x5a0 [kafs]
 afs_create_volume+0x22b/0x500 [kafs]
 afs_cell_detect_alias+0x15e/0x590 [kafs]
 afs_get_tree+0x85/0x410 [kafs]
 vfs_get_tree+0x29/0xd0
 fc_mount+0x13/0x90
 afs_d_automount+0x1cf/0x3d0 [kafs]
 __traverse_mounts+0xa3/0x2d0
 step_into_slowpath+0x28a/0x330
 path_openat+0x379/0xa10
 do_file_open+0xe4/0x1a0
 ? alloc_fd+0x111/0x180
 do_sys_openat2+0x80/0xe0
 __x64_sys_openat+0x54/0xa0
 do_syscall_64+0xc4/0x570
 entry_SYSCALL_64_after_hwframe+0x76/0x7e
 </TASK>
Modules linked in: kafs rxrpc dns_resolver netfs ip6_udp_tunnel udp_tunnel libdes
CR2: fffffffffffffe0c
---[ end trace 0000000000000000 ]---
