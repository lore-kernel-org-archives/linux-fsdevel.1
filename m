Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458171;
	b=f8rUkS56jYaAKCSxpLjbKqM+ggGqY5vPtqy98xAQxTYrVrTGMz7skgBZfdMj4ir0ImsX
	 6SDMaToVzsYQYkWT4Iv42Wo+Ta7kP8jLgPG6b9k/atqNAOvgnDMSuMmjC4//kRnpuwS/t
	 BR2hDxJZc2gwxcYznm7T3yDqWXIB80IgS97MvS3tno8DV/gCHkTETL3GegjVqV8UYNkmA
	 o/FXo+8u0ccUY0xVv9EahLTEx9hBKjBVCU4rGWHetjTOdLdqY+Fgctn0tUV3MA+/3uB/E
	 HnrPe3GGUq5Z8jBi7BjQmUeNwVU556DjAqfYkuDjAM8936DDIF2raSV0cuR2Kai1i8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458171;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zcV34JjgDVGGyod8KIvK8ZBq7eQfVMXUfCYb10pyfnI=;
	b=TdZNb/zfNniWdnnjCcJp/TA3ASSdNMKstFc1yFrLB5Ze0XTk6y2/daeCBmW5IJgUosSs
	 RWopgYA7HjSsoIP6GrnuyNi35993yvlUNaHSV0Qj3GEBBvXbWaPdBhQ8B9uZEBzA7BYUv
	 AdPJrtaFhOEJS8sKEyjHyHgckVWjYH+wa9Lx9J0DaHMPLgthtb0dEpwpZehfpTp03f+p9
	 lweSZFTH/c2h3Y8V9LrjAKYB34zCuD5xx6zCRtIUrSHysoZoINShRuP0Zv51kh6fa5CoS
	 Dl+AHDlU+1dP+GTajTD93gZfoCG2vm+aUCYZjedmNlEB/BYB1PrxDm4m96HnkRRlg9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=vTJVIlzc;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 138E9606A68E;
	Mon, 28 Dec 2026 11:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 138E9606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=vTJVIlzc
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 29114C935C; Mon, 28 Dec 2026 20:42:50 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798458170;
	bh=vxx1Q/b5HvnfMshJV9djMS8wMxcob9nopLwqKWSRS7E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vTJVIlzcg7tjGLCtBr2bIpLlmnZIViB4gFbzs4y8aHkdPTG+z+c5eMoYVLTmqa4yG
	 IDRf2KjsR1ruGZ+NXdFQ99A0q2nvo1KOUiMhDBKj8/AomN1/EG9LJzfft02KvlxNr9
	 eqPrOaDgbp+fE9ZBTo+UbJFuzMk+9D436MtPjfN6RoSfO+n6b/RkXoKH8PUvHEz4xD
	 KX0G9ZIvwMEhx8OveUDDYixE5dKbVBBQ+c+gBOs9CUR1mphhEMUm4Uwz+AitfFejen
	 O0UqWMe1Z60d3/22SbXhlEgfuKbxYQdgfihCe4QgwsTSVszkKpe1hRk/hvo2rxX5Pg
	 uzifmDfBwWUrg==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Ali Ahmet Memis <ali@iusegentoo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v4 4/6] ufs: do not take a filesystem NetBSD has mounted for clean
Date: Mon, 28 Dec 2026 20:42:43 +0900
Message-ID: <20261228-ufs-suj-4-v4@snowrabbit.org>
In-Reply-To: <20261228-ufs-suj-0-v4@snowrabbit.org>
References: <20261127-ufs-suj-0-v1@snowrabbit.org>
	<20261223-ufs-suj-0-v2@snowrabbit.org>
	<20261226-ufs-suj-0-v3@snowrabbit.org>
	<20261228-ufs-suj-0-v4@snowrabbit.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

NetBSD has fs_clean at 2, FS_WASCLEAN, while a filesystem that was clean
is mounted read-write, so it is what is left after a crash.  ufs reads
it as Solaris' "stable" and mounts the filesystem read-write.  Mount it
read-only, as one with 0.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v4: unchanged.
v3: unchanged.
v2: unchanged.

 fs/ufs/super.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ufs/super.c b/fs/ufs/super.c
index 96b6ccb0b..2cf1021e6 100644
--- a/fs/ufs/super.c
+++ b/fs/ufs/super.c
@@ -1173,6 +1173,12 @@ magic_found:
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

