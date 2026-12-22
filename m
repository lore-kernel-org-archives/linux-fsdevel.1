Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957764;
	b=X+veTefNh7yTS064f7tYOW7pAjQxNEhg8/ZueDZ4Aw9XxnZwFp0nUmdFQnAK41R6EJiE
	 oBS/mV89RXBX6Y76MEz1k16zRxLEz7HbmPLqJl0FHT/T3awACEJ5AKtajYT6sQvk5p4ih
	 SEA6fuYF86kDHfH1kOhAWZ1mu2uXNC8kYtQCgggas3dc5X80nE8buTs+95Xq+hdMJc2Ld
	 y0lpCVfk+6NaU6slvFEi498Gz00QTI8Q6YP+8XTC0mx4e9OfLaCznZO9sE509qd5D4Usb
	 aw+wG+jcjzb86zvJwym/TkYoA7PiVkNy/0+zQCXtYKlP/Ods0/T7QQoQopbfGQK2eDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957764;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:To:Cc:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Oj42x3NNfkCsf0vkeuBakZOzm7z8Lw5m4GbHLb49NoU=;
	b=bORtK3rX1DEu0UL1FT2gYT1dFNt48MLRAnQRAvHR+zyRtcG3CRBNSeTYjIwBKylM1NWF
	 S0pP0xQ/DFCf3F4ts/Y/lyJwK2Ej3kN+rQeOSPhIXNg3CZkwoawUbwL2kVK6VtuTGY12V
	 wLTRpUDuOUQx+tHa5eGOZxIGgTa94XuTpBXUzKTtccsNIlMTX5mb+Cm/Ae+0jTAL8IkrP
	 iJ7ztTS8GpuByeQjwL9YbWtkrNbn1TxscWLfljIMLnsD87TTaRnMdsmJVg/sY6gVstnNZ
	 4X11EKF18hmXioKD5l7bVLwnP5e/OCrR40ibkBWc66l0EDTJeeD48UnVEzNRo/Hrecw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=XavMBCDQ;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12321606A31A;
	Tue, 22 Dec 2026 16:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12321606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=XavMBCDQ
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id E2799C935A; Wed, 23 Dec 2026 01:42:41 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797957761;
	bh=ak6fu+5LkfHdHzSqwx24O3HqadOcrOFmdngZ7gbd9Po=;
	h=From:Date:Subject:To:Cc:In-Reply-To:References:From;
	b=XavMBCDQ7i8oupHrGT2KhzEaVJKf8bB47E4s4IVuOj2NpsIw/wuQrwyEiEwDsQ8hu
	 Pu0Ty0hN/7sG2noaN/AWtMvG34RbQOfILroR6ocGTKITsAlrYQ/W/M1lk3eoCM/zxd
	 dEhNXvpX2pjbA71ti9WBYvJOr1jGy7AmSfN+nzEC9zQghFBxYY7n94p1oDfT+lw4WE
	 DNM1VnelR3N6RrO72yZ4dbTx1tfMFRnL8gLEYfciAxowRdlt9YfQ04nR8i9jtZlmpb
	 ZQzthTtWKx5KAx+uQWoqYL0hc7E41LwMfFJFA0XtRy1l3PEisUfo+dzWCINxhoWroH
	 jUuql98oMPABA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Wed, 23 Dec 2026 01:32:48 +0900
Subject: [PATCH v2 3/5] ufs: do not take a filesystem NetBSD has mounted for
 clean
To: Alexander Viro <viro@zeniv.linux.org.uk>,
    Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
    Ali Ahmet Memis <ali@iusegentoo.com>,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Message-ID: <20261223-ufs-suj-3-v2@snowrabbit.org>
In-Reply-To: <20261223-ufs-suj-0-v2@snowrabbit.org>
References: <20261127-ufs-suj-0-v1@snowrabbit.org>
    <20261223-ufs-suj-0-v2@snowrabbit.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NetBSD has fs_clean at 2, FS_WASCLEAN, while a filesystem that was clean
is mounted read-write, so it is what is left after a crash.  ufs reads
it as Solaris' "stable" and mounts the filesystem read-write.  Mount it
read-only, as one with 0.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: unchanged.

 fs/ufs/super.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ufs/super.c b/fs/ufs/super.c
index c79b5e8e8f..fc4e462488 100644
--- a/fs/ufs/super.c
+++ b/fs/ufs/super.c
@@ -1140,6 +1140,12 @@ magic_found:
 			UFSD("fs is clean\n");
 			break;
 		case UFS_FSSTABLE:
+			/* NetBSD's FS_WASCLEAN: mounted, or not unmounted */
+			if ((flags & UFS_ST_MASK) == UFS_ST_44BSD) {
+				pr_err("%s(): fs is active\n", __func__);
+				sb->s_flags |= SB_RDONLY;
+				break;
+			}
 			UFSD("fs is stable\n");
 			break;
 		case UFS_FSLOG:
-- 
2.54.0 (Apple Git-157)

