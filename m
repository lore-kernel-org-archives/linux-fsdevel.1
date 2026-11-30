Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025388;
	b=ZgsLrH0JwX/9RRpf8Tbsp0I+E95Tyi6fAHkbPa3BoXfctLVPOuodUk+7CJmQ+QMQ1Rqz
	 dWbtFdexkCqEYRyXxW2dNRZkEgFEK+m2yAXHE+qX9aOMwbueoUup/GWTgYPYahzuD8bin
	 m39gsff6l4JIysPHs4NCxZ9EIxUhMDVuDB3jGfJtB4CgZrBRJ8HC8tPXA9fUEOtdqWkmV
	 YjwQGCM7sBXKF4hQrtYNiVT91C/2nDzRcHD4XHDZfzLlXyf8rOlXqEpFTs3vlHxsG0xQM
	 GVKfJoe5eH1X/UCv6KCMRZsReyoOWRuy4bzipntdsRIUsqdc09YMDRTI2+qUdFSXxYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=ZRiKpM4QuKcAmR9eNixwGwsy+EMSIV8jf/0l9jve0J4=;
	b=psmrwxgRj1JAlfNr+ZfPGwQ9HMmWAkN489vE8e0mGpxKEninmazIdVBI6CnrGEsA560d
	 0CYK6c3GvgyXUmy046P6hkWPaBlPlxgvuY9YKb9BZhHhJfRoumoe0fV9igxBgt83eRAHK
	 w6E17WkvGNJw6FQQ3iiheWW6tJomLATXJ4rYq8HVRdBTQjesHWbIF0ev2fDhDek4vYzlV
	 2x3lXQt9YaGvy2Cz8UpiRmp4HHcGIK7aY56weJXQ3PyvLwnuaGZ5/GwRx/2CZCZ4nsUgo
	 moRrebpzKl9Prg5JC+A4k+I83v8QmmGqtpyy2/F6ytgD50dY00J4TYQJbv6+bE015Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmteFG33;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3829606A31C
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 07:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3829606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmteFG33
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-863bc454a85so321505a34.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 23:56:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796025387; cv=none;
        d=google.com; s=arc-20260327;
        b=prDsXxLFUn7iyld1FPhc8rwOgzb/WHVAytRpZaBsuH58CsEQWtLuDcPFMgUwydd0Dv
         k1VWL3RSNGSuRz+VzKUvZpqmKMjhTcfkUBVkkttdUhSyrqPTsOx9yJAiMgtOWEI0nNue
         rlKAa5PO1Hen0cLsCviMrE0DUvzLGUc4CTYXONLht46Ctk3SW/EWbSPBTN6HCIG1hDMm
         zi6mcBlwW2RtCFyr4Tignp+fWu550rvIBXqd4pURxj8KnNcKgjUANQiHQJGlXCTbGtvA
         7o3V8UAIzl+X+fnQmzNs0yPq6ekpEcEXjeAd+oz2WKjgKdo3cyqnoNHXHr1XQm5gzkQN
         xEGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ZRiKpM4QuKcAmR9eNixwGwsy+EMSIV8jf/0l9jve0J4=;
        fh=w+/oWN+P7qJl8koyfQesdDFjwPYPugL5Bx+xWAElOgo=;
        b=KNLjp9z90webtFJU07TN5DyZmJJzCiyoaWlMRQdzIjU5lEusRt4oLmk4US0xVJh5LN
         tYNLztTqmYM+j0BTjlSQCsPJA/Ab/Xp4bdBSdvRzuc5Xx0B8I7h/HiyfLn1cSZLgih1U
         elCVp8grsm6DuXk4lC9Rqd5zDuhyOfzRzJrxupKITVt0x8F7Ha0BnYJ3U1WuH65FMdVy
         Fb2Ksug1ttx5SHoCSOJDerBw04mAOyWsYeNBJcxFEYaqzlKum6mL32lBy+MQwcX9GPWh
         oIhCG+QPnSsetCXiz34E/8ekGFa0JjomDa/AD3Nbym1Wo3CUMiwi5ndzHYkqKnwtl6RI
         clXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796025387; x=1796630187; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZRiKpM4QuKcAmR9eNixwGwsy+EMSIV8jf/0l9jve0J4=;
        b=lmteFG33Mp4wX85Kn9YwbZEMG5NKp5ct2t7WfXj8R7YGMOPEY6ThpQNhwcvjtPVP3N
         3D3HH6TT0fpCfUezQb9rx8nXPofadTw5rYi4ksmeP1UebV/4fu+3ZBk4Em6SgFW9jdHf
         1Cjdg/sOSdfiZolxsoyyD2zMAXc+uLzGr3K3OO2XjsJpQy1eeeCWyLrbpmGL51LP8yqd
         kJeGhDy9yDARP6cUGuo44VPJucFyCsAwGpXLX5/Wi2MRJ06xzdHkyoKjrn6b5SFviSAv
         djgzQ4nhKmXYHo7PYOCAQO77hFY669qHOCjJi4IdjtRBTENipAJvkBW2rtB+3+K15qeS
         o8sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025387; x=1796630187;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZRiKpM4QuKcAmR9eNixwGwsy+EMSIV8jf/0l9jve0J4=;
        b=W4cDrUT1UEED0eQUO9SL3nqJdW44tSh0iRfw55mpBPlrNp3fC9ezVz6rhYrB51gde4
         Z3ZPhhs0XkNA8nyJuTwo0Tkzjq+9lQL0efQgYLjFNjBn3AlgnKzRFylEYtjP5vbwqfBb
         XsUoO8fsSgmFeWz7lwDlz8YQfXYDSJhLF+eynJGt0CeDIdNDJyhQHlMbFEo7nAYYbwuw
         IH1qHaN20rKMw9MvLhZvkEdK7W98+zySip1SdoYrdOG/kxRl3/tRolp5tCC6flr6vzI4
         DNKSc6LSFSyTIrApEVQ53X/EkJQfMvv7ZvHfwiohvQ0TNjGj42IPTZMrQFM8RGJZUwbh
         qqBg==
X-Gm-Message-State: APuU4Z+7U/b63ypkYIdcy6l3lwfa+WOk1p6/M9EKXRmmvfgKbm4dl14Y
	s755BJP7KS8wfYWA8ohmj4RdhiQr1KlqCt3YSSd8UsNCsqaizEb4zASUmBfEv9Jz3YKkP7QL8Af
	dGEycoeM1+VPYfsQOoAqjewUD0Bu4Qv0=
X-Gm-Gg: AZFdTZfdgsDIizDqSulkMFFw6HHhC9+Al+fjyb/3p4Aph85Ulm2Dp/JJv5reJvqkeO5
	gGW8fIU0c5mAOATsLhguJXcbchWzx+n9uYSphBbTKHCO2H+F+7o9VhxD0JqGUsGjR9Q93YUU5Rc
	Ktja58MT5ZhfzZpXsSRy0az6qZyzE11vSEXqNOzAoh2IcJF1JASkdCKinte76zCjbP4RyJ+DCBt
	ulHi2xkgpOXhp9Y+OhYhPZ+8U1W8V316azx7dznh/aamJNXiEKMPmFSbjDckCQVdUrP0VRmRrwG
	56EpTBB0esBsvxP6wsUqOSLYIHyWwedJQV0TlAeYiG7nopogOkpWM7IlOfzVrjc3aS5EbI6w19p
	c40obtdb3MZrFdPA2O++U2fJhUAOOmn47Mqs7yDfkEtRtGxCZrijjPMz38hbfgc8ujDdyCCdnx7
	OzFKeZ1ByyJgBFJg==
X-Received: by 2002:a05:6820:a74b:10b0:71a:fe9a:6e91 with SMTP id
 006d021491bc7-71b395fe3d3mr18415050eaf.84.1796025386763; Sun, 29 Nov 2026
 23:56:26 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Forest Huang <foresthuang3@gmail.com>
Date: Mon, 30 Nov 2026 15:55:53 +0800
X-Gm-Features: Aa3M54q01VSHemahL9z57mTLH0QIHMoIFAITaYBxzztjqgLjPjBnWmlkpORG78k
Message-ID: <CA+_=DuRsVXZuvxJuGBmLX-9=p-K9wa0k+4EW9F_hOJU_ATbCQQ@mail.gmail.com>
Subject: [PATCH] fs: require CAP_SYS_CHROOT for empty mount namespace reset
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

copy_mnt_ns()'s CLONE_EMPTY_MNTNS branch replaces the caller's
fs_struct.root and .pwd with the new namespace root.  This is
equivalent to chroot(), but the only privilege check on the path is
CAP_SYS_ADMIN in the caller's user namespace.  A task rooted in failfs
deliberately counts as chrooted: current_chrooted() is true and
create_user_ns() refuses to create a new user namespace.  The empty
mount namespace reset clears that state: after
unshare(UNSHARE_EMPTY_MNTNS) with only CAP_SYS_ADMIN, current_chrooted()
becomes false, unshare(CLONE_NEWUSER) succeeds, and the process regains
the full capability set in the child user namespace.  The same reset
also clears an ordinary chroot.

The PoC runs as a user-namespace process with
CAP_SETGID|CAP_SETUID|CAP_SYS_ADMIN|CAP_SETFCAP, no CAP_SYS_CHROOT and
no CAP_SETPCAP, no_new_privs, and a private fs_struct.  It enters
failfs with fchroot(FD_FAILFS_ROOT), then shows that
unshare(CLONE_NEWUSER) fails while the failfs root is installed, that
UNSHARE_EMPTY_MNTNS succeeds and clears the root (open("/") reports
nullfs), and that a child user namespace then gets the full capability
set and can install a tmpfs root.  No host pathname escape or kernel
privilege escalation is claimed.

Require CAP_SYS_CHROOT in the user namespace that owns the new mount
namespace when the caller is currently chrooted.  This mirrors
mntns_install()/setns() and covers both unshare(UNSHARE_EMPTY_MNTNS)
and clone3(CLONE_EMPTY_MNTNS).  A non-chrooted caller keeps the
existing CAP_SYS_ADMIN-only behavior, and the devtmpfs boot caller is
unaffected because it passes with init_cred.


HEAD commit:    8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
git tree:       fe970b05333fb8e41da21e9e289f652abcc7cba7
source version: Linux 7.4.0-rc4
compiler:       gcc 11.4.0, GNU ld 2.38
QEMU:           6.2.0, x86-64 TCG

Console output:
https://gist.githubusercontent.com/ForestHYS/bf96bdc7ca4b82b7634028a80ea5aa18/raw/810f10a97a53d7c5ff3a3dfa3761265cf8b28b88/console-output.txt
Kernel config:
https://gist.githubusercontent.com/ForestHYS/bf96bdc7ca4b82b7634028a80ea5aa18/raw/810f10a97a53d7c5ff3a3dfa3761265cf8b28b88/kernel-config.txt
PoC source:
https://gist.githubusercontent.com/ForestHYS/bf96bdc7ca4b82b7634028a80ea5aa18/raw/810f10a97a53d7c5ff3a3dfa3761265cf8b28b88/poc.c
Init harness:
https://gist.githubusercontent.com/ForestHYS/bf96bdc7ca4b82b7634028a80ea5aa18/raw/810f10a97a53d7c5ff3a3dfa3761265cf8b28b88/init.c
Fixed-kernel console:
https://gist.githubusercontent.com/ForestHYS/bf96bdc7ca4b82b7634028a80ea5aa18/raw/810f10a97a53d7c5ff3a3dfa3761265cf8b28b88/fixed-console-output.txt

Build the test kernel from the commit above with the attached config:

    mkdir -p build
    cp kernel-config.txt build/.config
    make O=build olddefconfig
    make O=build -j"$(nproc)" bzImage

Compile the PoC and the init harness, then create an initramfs:

    gcc -static -O2 -Wall -Wextra -o failfs-poc poc.c
    gcc -static -O2 -Wall -Wextra -o init init.c
    mkdir -p rootfs/proc rootfs/sys rootfs/dev rootfs/tmp
    cp failfs-poc init rootfs/
    chmod 0755 rootfs/init rootfs/failfs-poc
    (cd rootfs && find . -print0 | cpio --null -o -H newc | \
        gzip -9) > initramfs.cpio.gz

Boot the guest:

    qemu-system-x86_64 -m 512M -smp 2 \
        -kernel build/arch/x86/boot/bzImage \
        -initrd initramfs.cpio.gz \
        -append 'console=ttyS0,115200 panic=-1 rdinit=/init loglevel=7
selinux=0 lsm=capability' \
        -nographic -no-reboot -monitor none

On the unmodified kernel the PoC printed SUMMARY PASS and POC_EXIT=0,
with unshare_empty=0 and open_root=allowed f_type=0x4e554c4c.

With this patch every chrooted empty-mount-namespace transition returns
EPERM, open_root stays denied, and the PoC prints SUMMARY FAIL /
POC_EXIT=1 because its bypass scenario no longer succeeds.  The failfs
confinement is held.

Fixes: 9d4e752a24f7 ("namespace: allow creating empty mount namespaces")
Signed-off-by: ForestHYS <foresthuang3@gmail.com>
---

Validation: scripts/checkpatch.pl --no-tree --strict reports no errors
or warnings, and git apply --check succeeds.  The patched kernel was
built and booted in QEMU; all chrooted empty-mntns transitions returned
EPERM and the PoC reported SUMMARY FAIL, confirming that the
confinement is held.

diff --git a/fs/namespace.c b/fs/namespace.c
index aecd05ac0..320b6e903 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -4420,6 +4420,17 @@ struct mnt_namespace *copy_mnt_ns(u64 flags,
struct mnt_namespace *ns,
  return ns;
  }

+ /*
+ * Creating an empty mount namespace resets root and pwd to the new
+ * namespace root, like chroot().  A task that currently counts as
+ * chrooted must not lose that confinement: require CAP_SYS_CHROOT in
+ * the owning user namespace, mirroring mntns_install()/setns().
+ * Non-chrooted callers keep CAP_SYS_ADMIN-only behavior.
+ */
+ if ((flags & CLONE_EMPTY_MNTNS) && current_chrooted() &&
+    !ns_capable(user_ns, CAP_SYS_CHROOT))
+ return ERR_PTR(-EPERM);
+
  old = ns->root;

  new_ns = alloc_mnt_ns(user_ns, false);

Thanks,

Forest Huang
