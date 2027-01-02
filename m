Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798871073;
	b=APEj/4VF3u3GDYzT9xkBAy0oQTEHfNZRjCgd6V9QX3a12Zp9Dj9yCx1wbB3IyLBglkhp
	 xflY0bBjiQ5MXqvxDhJn0CG0FkXDfNIBbEneZjq0/qC/oqZTVm5vUqfpfwjqVSVX29dLB
	 rRYfs6//e/ZkDkqNxaJ/S+AAAW8rjo61Dh+SSCDtRR1SBD1oh9JtfoXbl3IRS8XSPcULC
	 7MBcornMRF30HIeokxfDYkhNF2omiKDbPb31YydJ91hUjTv0GaMzlWKm9BAms0GwkJDwG
	 LSCGtPnLiiNuHzeMxpl47k0JAX662+wfqk3hr++xFrNW6dx6DTcMuEWVkz5EmG/L/Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871073;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TR/azMWe/82B8dTvvxM+1lNx4kBsAGz2GXmOWQYvqgI=;
	b=COTj4P8eb0FnMgiVXSHxNyEuinQ7H7mlD2oPXq0cTe0/cPzyazVZxeEFqGlLymjM1rjg
	 L0R3RxMLK+9275Zer8TjNAdIVb9q0DOKRKlS/ASn+udMG80aZMHLwEX7MgunBC/RgIVaZ
	 VWXJ8c0bv2c2BmaL+rRAplI9ZtDuE/yP0gqiJf6ENJiYaLnBF70/skUdVvqGSgtwG20vc
	 Md0NuGsHoE8yscGF2FqkMHyn7GeroYY3FYpTbRI3euGZ1RK98eosgUe6xycffNXpYjzGm
	 4p3SkMC/QJZnZpCkKpR3FpLD/vV4HOglWSn/oMTLqu/UG0wloMNyjgUCqGGCIYqrW0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmY3oJiA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E19606A31F;
	Sat,  2 Jan 2027 06:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmY3oJiA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798871073;
	b=o/txXe3B6A4vVZonn8JbTXE3fV9uIBSSf+B2q7NwCqXmFTHK5tSgkCWgGxqg8MG1ie67
	 rZfMZCJmmGg1/AXJzSg8QR1NGeqearUDHJ29AShR+A3i5Kfq8MNT7pBp2BMfPXqNaoLKb
	 sWThW+LsizZv6Uthsl++Av7XtwV9x65DUgaZPIemmER06EuY3FAE3Lajoohns7OqkSOWc
	 Eq9LxUVwQmVT5k/bqFruB0fKkS4Sc3tuQOm6idO/H1mgybFUy7ql4QFTcBB8Xsb/oDnef
	 NjVlo8ag7Pel2uIoooRTB2bq9Q6uj2kSOlpopV9vtyaje0Zu7Z7+E2KfTSVHglnTKJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798871073;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=TR/azMWe/82B8dTvvxM+1lNx4kBsAGz2GXmOWQYvqgI=;
	b=pcNew8x0vW5P0t71Fzbjr6O5Ca28Ga5yLh/VjO930laK3nfT+LPHKs6gwxAiZma8GckV
	 cmENOTdVIjRbomZ5Jmay7kU0I6VBBF6f6Rj4YGZG1fK3uL5qdN4WpJPrv9xezq8BIkcvt
	 fRKFAqhYYyjLtPmoMAynIFcRXWWa16BnS+HKQd2ooq4kw7QWSLzkUcW/BEAYcoJYbp9m5
	 vzS0QKFSoK7PUYR1+zZ0+ZY0FXEtYZkXOTCTwqiMsHS+0JCvt8/P6lhVX3eTXzK+Zy2wk
	 Lzpqs/tM/73272hpm9l+yQ2QLSHFhsRPdpKR746lx6tF1KNJZYA4msAvaCM3MKa4bNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A599B1F000CA;
	Sat,  2 Jan 2027 06:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798871073;
	bh=TR/azMWe/82B8dTvvxM+1lNx4kBsAGz2GXmOWQYvqgI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mmY3oJiALq9pJpL7/dCtRPyeMxFjYg8FE0mXNSgyp1v+6cgCnqjNR0jH0lqRQ/mm6
	 IShM9VvZVj7FlIlCe3gA4hLFA2vaG/Cp+kbwm2XrfzYMO9HRAayXH/psb4Ck0yjrCY
	 NTAfsqc0W/ZlwpWJPiVSCpURh2SlN7yjNvphh/MvTAd68hQX0OUD94FnMrEKVEvPmC
	 EhA4+uGSomt/13yd9X7RblabnTRlEvA8dig+TeNll3kWYPFILSmeyHTlzg6hl/qVxA
	 YsBkhj/wgf53+GrqrLlz281GlfEQLYKFBtBif2g5L5l4Kx1JgzvcLZBmpu0BDw1qpH
	 ASJ7mmiZaf8iQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 363D959499;
	Sat,  2 Jan 2027 06:24:32 +0000 (UTC)
From: Fedor Truntsev via B4 Relay <devnull+ftruncev.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 00:24:32 -0600
Subject: [PATCH] fs/fdtable: align fd_array to avoid file_lock false
 sharing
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
Message-Id: <20270102-fdtable-align-fd-array-v1-1-ed48ebf75f25@gmail.com>
X-B4-Tracking: v=1; b=H4sIAB+YOGsC/x3MwQqDMAyA4VeRnBeIVRnsVYaH2KZdQLqRylCK7
 27x+B3+v0IRUynw6iqY/LXoNzf0jw78h3MS1NAMjtyTenIYw8bLKsirptyEbMYHEoU4TsEPbvT
 Q4p9J1P0ev+fzvADhJ6F7aAAAAA==
To: viro@zeniv.linux.org.uk, jack@suse.cz, brauner@kernel.org
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798871071; l=1808;
 i=ftruncev@gmail.com; s=20270101; h=from:subject:message-id;
 bh=DLSq36estO4ryZxyvdZ5LbD8uVYLl0HEXxY8GE3tOck=;
 b=yTrzQAdiOM683TCQszN58mD+vsGut1BvoAiQL31VWTBJ/p6yv91EOwLxYcHJrZQ2Ju9K1ax8c
 bIj1WYQUM3CBas8NfsKt2S11iT3oBjzon+F/aPb6PFIwPQsOyf1PmGb
X-Developer-Key: i=ftruncev@gmail.com; a=ed25519;
 pk=gOiF6ZDBg7UvEnd2gP8u7/MWbBAQrRWPdd7GOrA51t4=
X-Endpoint-Received: by B4 Relay for ftruncev@gmail.com/20270101 with
 auth_id=2089
X-Original-From: Fedor Truntsev <ftruncev@gmail.com>
Reply-To: ftruncev@gmail.com
Content-Transfer-Encoding: 7bit

From: Fedor Truntsev <ftruncev@gmail.com>

In struct files_struct, file_lock (____cacheline_aligned_in_smp) and the
adjacent next_fd / close_on_exec_init / open_fds_init /
full_fds_bits_init fields occupy 32 bytes. Consequently, fd_array[0..3]
on 64-byte cacheline architectures (and fd_array[0..11] on 128-byte
cacheline architectures) share the same cacheline as file_lock and
open_fds_init.

Every open(), close(), socket(), accept(), pipe(), or dup() acquires
file_lock and mutates next_fd/open_fds_init, bouncing fd_array[0..3]
out of L1/L2 of threads performing lockless fdget() on low file
descriptors.

Because struct files_struct is already L1-cacheline aligned via
file_lock and sizeof(fd_array) is 512 bytes (a multiple of both 64 and
128 bytes), adding ____cacheline_aligned_in_smp to fd_array simply
relocates existing tail padding before fd_array with 0 bytes of struct
size growth (704B -> 704B on 64B cachelines; 768B -> 768B on 128B
cachelines).

Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>
---
fs/fdtable: align fd_array to avoid false sharing with file_lock
---
 include/linux/fdtable.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/fdtable.h b/include/linux/fdtable.h
index ba2536c3b..5159f7b46 100644
--- a/include/linux/fdtable.h
+++ b/include/linux/fdtable.h
@@ -53,7 +53,7 @@ struct files_struct {
 	unsigned long close_on_exec_init[1];
 	unsigned long open_fds_init[1];
 	unsigned long full_fds_bits_init[1];
-	struct file __rcu * fd_array[NR_OPEN_DEFAULT];
+	struct file __rcu *fd_array[NR_OPEN_DEFAULT] ____cacheline_aligned_in_smp;
 };
 
 struct file_operations;

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270102-fdtable-align-fd-array-00df45dc324c

Best regards,
-- 
Fedor Truntsev <ftruncev@gmail.com>


