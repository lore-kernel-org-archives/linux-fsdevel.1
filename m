Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418341;
	b=R06Q7hdEO425iAAiBtLGXpQmMEX9R3sk8cktizjc3tI+VTl9Tj/99HthU76ao48wqMt7
	 Vye4Z6Y23LY+u6fLcdM4QFECoZD9JUTUO17ROsRjd03MNvk5/KlrzIEPyxLmYK8anSPyX
	 Eu1xpghAZdQZ/E8wSNxf0iUnUTXMPBYBk2k/7/PQf0WTYdFe1xUvzFtzhlw/utix5tNWl
	 JAI5ZB+5w+GbMFJq9WsLmbxTgy5WIqQeZFiKPFbPsVWHpJg6ne7oTOgB583eMbAS9PE2D
	 wVKa2qjAGh4/iZdMZo3lRl40oFJ/7QUTVw8eloJvLoz4YHL+X6ipn/3urtLG8TxR6Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gQpbzpMjRdS+Y+xEdbYdl7prPa1ZZSlqjXSwN6W8KZU=;
	b=byfqnt+mBr/0Dbv9fWW9fR6GfcsEke02CEvsKigRxzU/mWM8ho578atChpnefD/mniSy
	 Aur6JejJacvUTHwZKnGzBQGc/ej7TON7zSaUE0SBCtNzhwPn/vXOVQ21+bDSdrmeksODj
	 A11YTJm90PsrlH7oy6BnbT0WVm09gk27TOHSZkkja3bcwmnmqUclOwfO3MSHdSMbFB8cJ
	 BuNuh++N2KNL8aDcq1D7QqaoXINomqUv0rMEdMxWCCMGjtpckxANlZeWAksN+mOc8jLEP
	 pcU3vxIdVFdkv+sD+PUpOy6Zqs8LopLxe8ZxZb1AxoxN4Lk2ZyjKrIHJRo79Yygaaig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pFYI7vvL;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEBFD606A6B4
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 10:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEBFD606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pFYI7vvL
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso990844a91.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 02:52:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418340; x=1798023140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gQpbzpMjRdS+Y+xEdbYdl7prPa1ZZSlqjXSwN6W8KZU=;
        b=pFYI7vvLgjyEbEAmpokp6A+l04EG4zefo6KpUQiTFNsMT5diJITE+C/VznUD3SlLyx
         vL7srQ/pQ988COEafxL5KARxlV6b+5vnQ/Xz591DIY/kaT2oCqoiT1R9u4zHYWn0l2aE
         itg2umd+YTU3nNtxRl+gcsbDJ20fcgbNo0HBVsVjPsB8ailCckUqrtFCY5M5/FU+cKNF
         CXhG8LSv1jE46vXDYKZV/oVwmaT+KkL9t7yRjXx0qY+fUads3rQmBEEytIzy3yNT+x18
         6cx9kmhSoAYLLElsux2rt02kDL5lVhqx4XR0Lm76N8eEFxEktMiQU6/9b096+p1JPK9R
         2/wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418340; x=1798023140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gQpbzpMjRdS+Y+xEdbYdl7prPa1ZZSlqjXSwN6W8KZU=;
        b=qPSv+hFdsTwVPOathYqJPoWmVdr4+kOPlGSVmAG5pskE7u7na8jeULDmR9wajRfGh8
         1JhMIBsUjE09mTLCPa7RT0Qg8P+ctv6z1cUJcJWQaHaHz109OrjW+hYRGxODxNBTzTwR
         xmmSR2HO/iIe36dkWKobH6v8CTYSnY5JtqwiVcX6/qEj0prgal5eMXJV2UGL2CnEvClS
         U0lh4TP4gkukQVYajEFboFG8i7iXF4eY5otrjsqrzUH5qrHsxtQFd2Yv7mx8zL+UlPgN
         QsoijVoaECofkbmCg7TIyHkiwWrnQ+NjKVayF8ArlJbIH9G+OtnVKLm0nKG6hV772MsU
         n3pA==
X-Forwarded-Encrypted: i=1; AL+hErF8tunaR48pGRMjIlyEML5u6u/7o3khfUKVLp+gaEuSqvj5Ixajk7jOVTGUgUkYw2GOcKHW1+eaWbQd99dT@vger.kernel.org
X-Gm-Message-State: AB4q+uFAoOqNaIUgGRqB90l4JnJR7/OZq/NelDl9tiqyPk780AimY4ec
	Klptcc7AQc0OAkyK7HSmbTF0ZNB2/wcEN7ZJ9O9LT2uEtLLgE5NohmeCBoOLknUTgIw=
X-Gm-Gg: AZFdTZfVAlHEk/WPgks+Gd0Mig/zjOj6vq2OjQTh5pcLW1hINJG8+J0ksBn4nbYlXdS
	ubh9ix+wqHVOXJP6LdUfFJvuzzF4Vz+nFDSlmp7uCwHCcc5zxF86V2bcPIHqq7KlC6J6VTYlD7f
	Htk8WYf4Dn86OT6AgbBUKaMWgnq0eIQjV7wH2nRm9BLjUR4WLPdurVDp4JYgTpGMGAxxRfEyfKb
	SJebdYdPNC3v90s1ENvAtjSGy1EWBesO7b5MUmzNKFmyOvR4xOcnUhXrcN/Wzo1SNpV0sszyVH7
	nGx/nt4Y/vM37u3wj8Sj5lOsTta4NKWPp0ji1Gcp3Wxcut80oXCm7EZ8dIUAbcnhmhaFNQQ0ZAr
	zX8wkk9jo2gRdYedYD348bxXX0i86R+xWtoCUUNj+acu4KtdGovBjxMXyv3NZ09JkCl2TcW1UfU
	LyYMghW3e0WCJyO6yxM0JAaxlivDjuA2LtnGBB34jh0e7iVDaHcdxrJCyhlPJAeYD2mhn4sHUVr
	Ez0Fxgx8ncHv4Mzi9Ydb5pllSwp5UnSEuSSFSuH6KhaD76ZRknEgpi291l/juKBDWmmScqd98FE
	l6jJRTpJpT7FwWOoxeh7qx2kZ5ykw1Hv+bX6W8uz1Wyc8LAYh2va4h1JR7i+k3kFlfP38Bg+09N
	5frBvluMMywcWqUc=
X-Received: by 2002:a17:90b:3850:b0:3b4:12a9:2dc with SMTP id 98e67ed59e1d1-3b94c74275amr1552901a91.8.1797418340264;
        Wed, 16 Dec 2026 02:52:20 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:19 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>,
	David Howells <dhowells@redhat.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Carlos Maiolino <cem@kernel.org>,
	Dave Chinner <david@fromorbit.com>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/5] f2fs: report the project ID and PROJINHERIT in statx()
Date: Wed, 16 Dec 2026 03:47:36 -0700
Message-ID: <20261216105146.1375614-5-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105146.1375614-1-adilger@dilger.ca>
References: <20261216105146.1375614-1-adilger@dilger.ca>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Return the inode project ID for STATX_PROJID when the filesystem has
the project_quota feature, and report the PROJINHERIT inode flag as
STATX_ATTR_PROJINHERIT.

Without the project_quota feature every inode has the default project
ID 0, which cannot be changed, so STATX_PROJID is not returned in that
case.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/f2fs/file.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index e2c0f50833..6bf9cee444 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1060,6 +1060,12 @@ int f2fs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->btime.tv_nsec = fi->i_crtime.tv_nsec;
 	}
 
+	if ((request_mask & STATX_PROJID) &&
+	    f2fs_sb_has_project_quota(F2FS_I_SB(inode))) {
+		stat->result_mask |= STATX_PROJID;
+		stat->projid = fi->i_projid;
+	}
+
 	/*
 	 * Return the DIO alignment restrictions if requested.
 	 *
@@ -1087,12 +1093,15 @@ int f2fs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->attributes |= STATX_ATTR_IMMUTABLE;
 	if (flags & F2FS_NODUMP_FL)
 		stat->attributes |= STATX_ATTR_NODUMP;
+	if (flags & F2FS_PROJINHERIT_FL)
+		stat->attributes |= STATX_ATTR_PROJINHERIT;
 
 	stat->attributes_mask |= (STATX_ATTR_COMPRESSED |
 				  STATX_ATTR_APPEND |
 				  STATX_ATTR_ENCRYPTED |
 				  STATX_ATTR_IMMUTABLE |
-				  STATX_ATTR_NODUMP);
+				  STATX_ATTR_NODUMP |
+				  STATX_ATTR_PROJINHERIT);
 
 	generic_fillattr(idmap, request_mask, inode, stat);
 
-- 
2.43.0

