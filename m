Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691181;
	b=Xnsmd5nCMxPK9HihbuYqjRl70oXA56e0b2SgguyuxPyyNAWlQcLTXe0jke1dC8FKxPvs
	 9Fz6xPFQYDeL+7vGGGr33+4bSX35zvKRRoOPnEApWc3WUZ2eeI1R2/OXFw+AQORqKrNlD
	 0OdabXjz3Unx6X0Q0HoSvAhTuzYwYRtqJ2BzmenH7hm1CjSK5IoiD3TssPRW7W5Y66kiD
	 2slQ53CjN8pF4ooiR86oAW8Vk5/Ji86QuflEdajvhrxSnPEZmLtypnFyp/3T41XmTsLuz
	 rp9mblULsQebglQhZgiacbnRqivCXDgDroJQnFU/Nd2eHsB/TsrGGT6hqKg1p24mbsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691181;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LPaEKjPQWOOwarHBR+efRwEO6Tiw7mH4rWgNnmpnpNU=;
	b=VJ9wGeWvZGv/LhojN3CilAgth9WdhJ+MpPbu3SK+NP+pt78rz1Piqw2Y25snAQFZsO0d
	 evr6XiHPUExKGtIOJsUTt4v+i1Hyk+EPc2osub4grebsB3HUGxHy3bSRrvkVcZPgVm+wD
	 +8gvs8Yxh7tQMekU12k9ort5x3Yq+L8cVttfX6Roz6EjYCOnIX0ixMRULDzdwbwty/zi3
	 xXAtxdrdDQoNjxopAABIxDgyEvHK31ex2sVmJqSIk4PjTv1V+qqHFMDSQrNmwcPkkMTOD
	 8IENBQlItHfQdpzrUKswHgMI0HDmnAheQEDGnqGwmSH/lxgCWjTRu/5Q33duH7c7xzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJMIkiH1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1492606A683
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 04:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJMIkiH1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798691181;
	b=aqEWXzI3UhHx00qEzfztpp4oNpmplL5yNKVd4AQG0JvVxA76wd8ecqTUt/ZVSi3ulzQr
	 4eSWUSyerVb1KUV9lvm2C7I8/A3xPySU4f6UURpG3mtlkeujjUBxvZ+ZHaJRndYX0T7tx
	 mAbvSVzOdtEih/V/WYK2hZFejj1neD2Wenu8K/TDCHfPeUSiKTUaCBINCrPHGoa6DM5uE
	 ofpo3Lq3wY17rkJT5VcuFWrHiqEUzCecNMiKNbGNVUsEAOSNhgMkVOPwozniTxrtiT1Mw
	 zvn4a9FRv4DouvNazhnjHjzhX3UFLuwt8PGHWCDg/d7E0sfBEMpgae5M5VJ688tEX0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798691181;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LPaEKjPQWOOwarHBR+efRwEO6Tiw7mH4rWgNnmpnpNU=;
	b=H7b+y8drZRv11SYCIxP8bnnhO4X0xqlNlDMi5OizK9PNttATTljftaYJpmyXHyTrwrZv
	 aLVusbRW/qbvYEINdYm+mxJQOHXntl9Ea4Z1Nen4gtEL/3arnqc58p0Q4y6L9nOW7+iIH
	 71xOBeyWE1CXdhgrNn40IczKuKeaImPrl0t2Ma164YMnOt6xSLU8wS0/afHHTVj8A1vss
	 fSjp6w5KnxIP+LRg0CED5NBViRcyv49a/yAr/qBlwSz7vtB58VnHmPbjjnwCbjrhfAMEa
	 k3BqF051J/RDZF+/6BUYbNG5jbudEsyIHeM9VZhKHbxRfPcfpx+nOpKywA59Iubs+cg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC4371F000DA;
	Thu, 31 Dec 2026 04:26:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798691181;
	bh=LPaEKjPQWOOwarHBR+efRwEO6Tiw7mH4rWgNnmpnpNU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UJMIkiH1HCoS3C+GeVa3yDCmO08oF2UgINY/ixYAV9EehxifYUn7HjSGNSrIMFcfc
	 vmrfO1FO2+ME/ZeMJOwQcaOUO1GWzaqGsKNc9b66Wj97k5DI9b6wEYUwfaXFYLW/b4
	 vV1P4PSumH0lT6T9Lbx+unqsrqkJKUigxeAx19gouXDNzETxWAJ8JpnZOMzPwSyE62
	 8asUf9Z5szKeetluykZe00vff+tREWUh+FcQzeJ01/IFp+0wMz7JnRLXFo6oHYh1jN
	 zqkbGRTpZ0QgPPHvSjLlcg/khMh+OMTiU1q8+6rv5dPU2QDrg6qIuaEjgkjB1lbELf
	 bKy051eswdEeQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4788058D49;
	Thu, 31 Dec 2026 04:26:20 +0000 (UTC)
From: Xuan Zhang via B4 Relay <devnull+zhangxuan.manus.ai@kernel.org>
Date: Thu, 31 Dec 2026 04:26:16 +0000
Subject: [PATCH] fs: bound the reverse bitmap scan in close_range()
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-close-range-scan-v1-1-39163867e84f@manus.ai>
X-B4-Tracking: v=1; b=H4sIAGfZNWsC/yXM3QpAQBCG4VvRHNuyq/zdihzYMRhpaQcpuXeLw
 6ev771AyDMJVNEFng4WXlyAjiPAsXUDKe6CwSQm0ybVCudFSPlvEmydsj1iXtosKUwJ4bZ66vn
 8knXzW3Y7EW5vB+77AUPK/sV0AAAA
X-Change-ID: 20261231-close-range-scan-bfcc79b60829
To: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798691179; l=3864;
 i=zhangxuan@manus.ai; s=linuxoss20261231; h=from:subject:message-id;
 bh=RyLQr4///YiW5V1WjKS21E+a4ov1ehlRbpJrfSc1IjU=;
 b=IbduvsvmzVG0I0Fg/xofY4yr9vAKfVhS/YrcZjtasXvihPt6MENtE+s9BRd2aamPP+Sd18QWh
 aNqDidBqMpRA7qgmIaitAWcAHFtMtCQ9r+6T2BP49ZxMhMTgxGMWtcr
X-Developer-Key: i=zhangxuan@manus.ai; a=ed25519;
 pk=d4Gy1pcMpRwOI4KxEYAy9D9AZ6mbJ9NZn+/M7GTjZIU=
X-Endpoint-Received: by B4 Relay for zhangxuan@manus.ai/linuxoss20261231
 with auth_id=2058
X-Original-From: Xuan Zhang <zhangxuan@manus.ai>
Reply-To: zhangxuan@manus.ai
Content-Transfer-Encoding: 7bit

From: Xuan Zhang <zhangxuan@manus.ai>

last_fd_to_close() walks open_fds backwards as far as word lo. When
it finds an empty word i, however, it passes all i preceding words
to find_last_bit(). On a sparse fdtable, closing a range that covers
just the last word can thus scan the entire bitmap while holding
files->file_lock.

Search only words [lo, i) and stop immediately if i == lo. Add lo
back to the word index derived from the relative bit number before
resuming the walk. The existing mask still filters out bits below
range->from in the first word. For FD_RANGE_EXCEPT, lo remains zero
since descriptors below the kept range may need to be closed.

On x86-64 KVM with a 1,048,576-slot fdtable and only fds 0-2 open,
close_range(1048512, 1048575, 0) went from 7396 to 77 ns in one
code layout and from 3794 to 77 ns in another. Each comparison kept
_find_last_bit() at the same address. In both layouts the time for
close_range(3, UINT_MAX, 0) changed by less than 0.2%.

Manus (AI) helped identify the scan, write the patch and benchmarks,
run the tests and draft this changelog.

Signed-off-by: Xuan Zhang <zhangxuan@manus.ai>
---
Leaving one fd open immediately below the range makes the old code
almost as fast as the new code: the backward search stops at that fd
instead of scanning down to fd 2.

To reproduce the empty case, start with only fds 0-2 open and set
RLIMIT_NOFILE to 1048576. Grow the table with these two calls:

    dup3(1, 1048575, O_CLOEXEC);
    close(1048575);

Then time close_range(1048512, 1048575, 0) in a loop. The table
stays large even though the range is empty.

Median ns/iteration on one Xeon Platinum 8252C, x86-64 KVM:

                                  layout 16          layout 32
                               before    after    before    after
  Empty range                  7396.2     76.7    3793.6     76.7
  Same, fd 1048511 kept open     78.9     76.7      79.0     76.7
  dup3() + close one fd        7533.4    191.4    3920.3    191.4
  close_range(3, UINT_MAX, 0)  7412.2   7409.1    3799.6   3803.9

The third row includes dup3(1, 1048543, O_CLOEXEC) before each call
on the same high range. The last row starts in bitmap word zero, so
there are no earlier words to skip.

Moving _find_last_bit() alone nearly halved the full-range time.
The two layouts place its entry at offsets 16 and 32 modulo 64.
Within each pair, its address and code are identical. The padding
used for this comparison is not part of the patch. Each number is
the median of eight boot medians, with 11 batches per boot.

Each of the four builds passed 22/22 close_range_test cases and
480/480 fd state checks. A separate posix_spawn() test with a closefrom
file action showed no consistent end-to-end improvement.
---
 fs/file.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/fs/file.c b/fs/file.c
index d1ff832e4..3539cee77 100644
--- a/fs/file.c
+++ b/fs/file.c
@@ -869,12 +869,16 @@ static inline unsigned int last_fd_to_close(struct fdtable *fdt, unsigned int n,
 		unsigned long set = fdt->open_fds[i];
 
 		if (!set) {
-			/* Skip the empty stretch at find_last_bit() speed. */
-			unsigned int last = find_last_bit(fdt->open_fds, i * BITS_PER_LONG);
+			unsigned int nbits = (i - lo) * BITS_PER_LONG;
+			unsigned int last;
 
-			if (last >= i * BITS_PER_LONG)
+			/* Only words [lo, i) can still contain a match. */
+			if (!nbits)
 				break;
-			i = last / BITS_PER_LONG + 1;
+			last = find_last_bit(fdt->open_fds + lo, nbits);
+			if (last >= nbits)
+				break;
+			i = lo + last / BITS_PER_LONG + 1;
 			continue;
 		}
 		/* Hop below the kept window in one step. */

---
base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
change-id: 20261231-close-range-scan-bfcc79b60829

Best regards,
--  
Xuan Zhang <zhangxuan@manus.ai>


