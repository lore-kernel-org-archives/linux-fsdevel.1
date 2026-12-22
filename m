Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957767;
	b=JeO2wTGC1BcIC+G1JSWEUAT3tia2Kdrgtdks88iCvhDXCM3jYqkwsCFmGpUBvJNLUeUw
	 TjyD1AOMD+lobqX53iRrywBWMg1E3aa/Js/m7k5tYlGAWTwYbVcCiNgbVPx8ItWjMWmJY
	 Ob60NxruiLGYlchYAsaFle2/EBa39G4h1SMIBfYjr+YAy6VfFy4/AGzRDHMQRcgrQviCM
	 DUJZduZjDrFpgHNvYRz+Spg0g9pCv3knoO2QvwLYq4v3Du1bUbUPz2tZNwp5hoktczbgP
	 9e20nUN4Spj8LHbd8PGQd7hMbOS+uR0orm2Q+n6YtqXoKTFFOoJF0ZgwphfIRrwZrlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957767;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:To:Cc:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2Ri1x3RL3GUKMtmctXwp3WNmec0JX2nphd8pCK2RkmM=;
	b=fqB6tU2GHWK0v2t2UU9fWijOA4zi4UvaXITXfEsvzFxzurG6uSr8s9L4ugTqGVwpO9+y
	 KMhyNA5/GT5Ttf5QHQlfRZmVQjfXDWLSPDRsRnEnSIAhCAlfLwCilhyzxQcm7NM4l23wK
	 /EKtOKYN/z/+VwczdLDDZKPJ3GpNNhEW97t0M8TWvV/Dg1IUfmsy8fQFGGwf1rVdtGDju
	 1x4O8KhdlwEcU3DuQe1jvJiEcxcF/CwDdzUhFIlDObooK8mS1rXWTnGpB6Fn7YP8gfsdj
	 3oTjIEFUXm4ot/Orq8WesTAF4S0nahi5kYFs1ORBsfuLa5JiUZRJXOVYV0Yakv7vFsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b="DT1Fey/V";
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEE6F606A6B4;
	Tue, 22 Dec 2026 16:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEE6F606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=DT1Fey/V
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 1A445C92FC; Wed, 23 Dec 2026 01:42:46 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797957766;
	bh=6pMwgxX0m7agKUdTXsOckdocTQT3g6LkCeda22niZmY=;
	h=From:Date:Subject:To:Cc:In-Reply-To:References:From;
	b=DT1Fey/VyDJX2IpslLcSx2XNLa2CumouOm8tQFuMnz5MRkxTCTQwjY4cuIlGaYNtm
	 X4vND5xzDAUGSd9i63fn5DsYvhGXkYBrmoNl0tTNfi8FEN3yfM/UsQyqjpkgtbO9X9
	 oUpMdaHFd1mP+Hc2jKyPAngnaID2OQUtmrUpW9HtSb84O/6H5rKENuJXnsGRRvn0in
	 oEQG6gsYbTc1LTb+1wWzDI0ARJN3TTBC1LfmaAPHmpvkgazZyGv9++soMFYJDcvpvd
	 a0AcCc7j1hi/RP6yVKL3GzsOVDoJmw12Eg6YSTL6L4gvaCIgrXp44OfkhRzIFcqR8m
	 t4E3cbjOlL6tw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Wed, 23 Dec 2026 01:32:50 +0900
Subject: [PATCH v2 5/5] ufs: leave fs_clean of a 44bsd filesystem at 0 after
 an error
To: Alexander Viro <viro@zeniv.linux.org.uk>,
    Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
    Ali Ahmet Memis <ali@iusegentoo.com>,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Message-ID: <20261223-ufs-suj-5-v2@snowrabbit.org>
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

ufs_error() and ufs_panic() set fs_clean to 0xff.  That is a Solaris
value.  The FreeBSD kernel tests fs_clean for 0, and the NetBSD kernel
and fsck test its lowest bit, so that they take it for clean.

Leave it at 0.  With an image whose fragments are marked free, removing
the files gives the error, and fs_clean is 0 then and after the unmount;
it was 255.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: unchanged.

 fs/ufs/super.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/fs/ufs/super.c b/fs/ufs/super.c
index 0a9a1abd5f..50ff1754da 100644
--- a/fs/ufs/super.c
+++ b/fs/ufs/super.c
@@ -269,6 +269,19 @@ static void ufs_print_cylinder_stuff(struct super_block *sb,
 
 static const struct super_operations ufs_super_ops;
 
+/*
+ * FreeBSD and NetBSD have no such value.  Their kernels, and NetBSD's fsck,
+ * test a bit or compare with 0, and would take UFS_FSBAD for clean.
+ */
+static void ufs_set_bad(struct super_block *sb,
+			struct ufs_super_block_first *usb1)
+{
+	if ((UFS_SB(sb)->s_flags & UFS_ST_MASK) == UFS_ST_44BSD)
+		usb1->fs_clean = UFS_FSACTIVE;
+	else
+		usb1->fs_clean = UFS_FSBAD;
+}
+
 void ufs_error (struct super_block * sb, const char * function,
 	const char * fmt, ...)
 {
@@ -285,7 +298,7 @@ void ufs_error (struct super_block * sb, const char * function,
 	 * marked bad goes out with the block device.
 	 */
 	if (!sb_rdonly(sb) && sb_set_emergency_ro(sb)) {
-		usb1->fs_clean = UFS_FSBAD;
+		ufs_set_bad(sb, usb1);
 		ubh_mark_buffer_dirty(USPI_UBH(uspi));
 	}
 	va_start(args, fmt);
@@ -318,7 +331,7 @@ void ufs_panic (struct super_block * sb, const char * function,
 	
 	/* See ufs_error(). */
 	if (!sb_rdonly(sb) && sb_set_emergency_ro(sb)) {
-		usb1->fs_clean = UFS_FSBAD;
+		ufs_set_bad(sb, usb1);
 		ubh_mark_buffer_dirty(USPI_UBH(uspi));
 	}
 	va_start(args, fmt);
-- 
2.54.0 (Apple Git-157)

