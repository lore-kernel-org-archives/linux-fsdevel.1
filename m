Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418340;
	b=hCEIJmpz3U7WXVOGZ7+Y81cykNe9ey+Mxt2IqqhANuBMyDQxpNiz7Y757qyrB6VincWq
	 xQgGBO1ID9tRe2yKMeszq+G9yncu0gDqdRa5J2btfhM7XRacWSvMESNDt2NQfsD7VOi7i
	 pqhRHjIQT0OPNZbKBbyesP+w7g2Kfcg7nKTTPhxEbLrB4DfoTEsrLCpKmgABCn0UIpbFQ
	 I1qTvXHFGcakr2ZadBczuoCUNGHEguJ7hgsce5JV9yiA6TaqhTlkRkS1p/BzL+mkYaXnj
	 Lvo9qg8naojeCHZuDOywwAIMbOI0wn9GeK0YxZpLZ7qCAC+iXF3RHkVzv+uiuwOjqnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oHTR06m/thu4M5C55sfCTUaDcUxmdcGFasRXjJeSARc=;
	b=amGj4bXhuVbv6jH95j8AfaZ22wh5DR+OkpfnjJOMb9ZvOWr9FE001G6lQz6hLtXfYStf
	 WWLa2MOzQ+dq8bKUsRNn4wI5vLedCOnD7vvrRy936bNunBpPbbtu2phQvz7sr4jnmRsxH
	 /pa2pgakXCXQrLs1bmbt+nrtaAyY+Vo6UUCOT+0dmyYf5AUktakFS1QWkqe41A82Nz07I
	 UJEe8bbYMovPyC6HUq+ZvfUesX0aRenmOSQJpsLeWF32/V87bAiocSmzHPnOpgXsddvn3
	 WzmCuuEwauRUinkBZG1Tdnz2EadjkM7KgHLvKi+zpIZoCCSqUnc5Jv4bBfKgUbu7Zng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Cmsc7UyX;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9851606A6A0
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 10:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9851606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Cmsc7UyX
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so882487a91.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 02:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418339; x=1798023139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oHTR06m/thu4M5C55sfCTUaDcUxmdcGFasRXjJeSARc=;
        b=Cmsc7UyXbRXspJ0IWnDLXdl5tfmk4O+OGgJA8+BFVH815VvIQ8n65sSk3ubZVp6OQK
         j2DqPQ3lLQbm2JaA0M83+zwgVRqPZxGre5S4gjHKO4y8Zjc7g/rDGGpqwRFPA/5986Il
         6kxSCLCeywDYNMfcVrCvcUHRsnsb2dx9iYZknPkNd5FdWgtLBLhNqH4HUedGHBKZsnJu
         P2e3RW5pcs2tTtCW/5EDOAPShfG/BsR17QoltDArse9qk7UkCb6kri4UEhL10WtfQ4+0
         tRGXMGXRb31j4vIay6IsQAjFoL92tfXeA+RSZf8PbQPHXf/UBp00LJAWfmec/DUkjVkl
         0aig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418339; x=1798023139;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oHTR06m/thu4M5C55sfCTUaDcUxmdcGFasRXjJeSARc=;
        b=BzDI77Aaq/E2xIeXVLC6uny7Ia0jBkprCsxaS9uDnjxgd7AHnZOBO+h/xlAJM+Jm4E
         cJskpdzAyo+DT79VHOA+LqNh9RGG7FtgBrOlC9Qd/pXaj/tKOvlaoF8ibviBJe6sNifG
         dIqvt9oRlc6gc4CziwHIosgiB3UZlyb6A6dElRDkJbSrJ3qXMQOv+SzYW6x/UpvURX+0
         xfkHt8PliFrWXFlm/AoMGzpMPeQ+Tb7JvPS/1EH4+KZzWal3M/0HHno3SCxT2Z8Y6Vt/
         b+vmletdcV0TcUStbkDzSEjK2GaIj22I9wmbagk3pjntZaY33ZMvPaIltIH3i8XognEM
         SANA==
X-Forwarded-Encrypted: i=1; AL+hErEOfDpAPzmsatYhHp3jPqtTRb7gOHH8sNilLbg2SY1un2Sil0C2iO5hBJr4nrjlJ2TMCzcpRPXEiyjKoFMj@vger.kernel.org
X-Gm-Message-State: AB4q+uEgKe0581oAQf3jNiHjwxIo9PUQ/ewoa8c9qo3qjKVQYrU4AqY0
	g/G43YOT8Mpe5yvi++ryMw4IgNyL10bSxTzUHywC3WxiqsxuSzx2ELYYjtgEWp3gBV8=
X-Gm-Gg: AZFdTZef0ycFRDyuKuDetHqqjf6NjNN+EseskW2ZviKG9zyWyCbk1XXxnn0jWTRKlzX
	E31sXV6m8dN86DmbhW+83exI1L9QTC6/UbbPDxC5qHE+29PbVS/Ob/a8icC0lqaYtBnHgmCOahg
	ptzic48y3O6A4PDqwMW/kcbgEndrGrMiUasO5Sue98dY7PTy2R0Q28WTkA0ZgrawHD3ACCF4X0K
	++Gpd7B1k/q/jFq8oleVK/nw9DsBFMc4MXIF7BaxLXg4rgY+3DlrD+VJLtjOsX3jeB3K0E9QzMA
	oGxUDcFBLcAb6NU0zmsNdOqELEc1pGK7r8EZK0oASUN6SGp60EE5C3xwPaHD57cjUKerhFk6cyR
	Irv+SBDtNL9E9xzSfZy8OSY/faao+QxVRCtoqvcx8T3fTel5gbeyBrOmW3BxDnNmjof1JmT7aOk
	EqM/XV8kdPorMI7PJjFzk0XZdHf4pt6Nke2NABcp+s+uQ/W0FlYv4v+LIrE4V61OwPRKrlbCn8V
	LstSkNyiEW4mHh+yA2JFUdumSXsJrIL2HHIbrLH5/KHhafsXohrQwCLl+dhk16d1YfEa8W9orlp
	H+drZ4vMDwQ1sZ7JWiKP0lSc/6O/7ncEgzqZAEUGBNiIIy5zSgaMyUYLhhyuDqq/HT/VfkxDHBm
	kyCB2od/I1offPhc=
X-Received: by 2002:a17:90b:51:b0:3b3:fd13:683d with SMTP id 98e67ed59e1d1-3b946061b1amr1952156a91.55.1797418339199;
        Wed, 16 Dec 2026 02:52:19 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:18 -0800 (PST)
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
Subject: [PATCH 3/5] xfs: report the project ID and PROJINHERIT in statx()
Date: Wed, 16 Dec 2026 03:47:35 -0700
Message-ID: <20261216105146.1375614-4-adilger@dilger.ca>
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

Return the inode project ID for STATX_PROJID, and report the
XFS_DIFLAG_PROJINHERIT inode flag as STATX_ATTR_PROJINHERIT.

All XFS inodes have a project ID, so STATX_PROJID is always returned
when it is requested.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/xfs/xfs_iops.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
index d307ec97fa..aef1e9bb24 100644
--- a/fs/xfs/xfs_iops.c
+++ b/fs/xfs/xfs_iops.c
@@ -734,6 +734,11 @@ xfs_vn_getattr(
 		}
 	}
 
+	if (request_mask & STATX_PROJID) {
+		stat->result_mask |= STATX_PROJID;
+		stat->projid = make_kprojid(&init_user_ns, ip->i_projid);
+	}
+
 	/*
 	 * Note: If you add another clause to set an attribute flag, please
 	 * update attributes_mask below.
@@ -744,10 +749,13 @@ xfs_vn_getattr(
 		stat->attributes |= STATX_ATTR_APPEND;
 	if (ip->i_diflags & XFS_DIFLAG_NODUMP)
 		stat->attributes |= STATX_ATTR_NODUMP;
+	if (ip->i_diflags & XFS_DIFLAG_PROJINHERIT)
+		stat->attributes |= STATX_ATTR_PROJINHERIT;
 
 	stat->attributes_mask |= (STATX_ATTR_IMMUTABLE |
 				  STATX_ATTR_APPEND |
-				  STATX_ATTR_NODUMP);
+				  STATX_ATTR_NODUMP |
+				  STATX_ATTR_PROJINHERIT);
 
 	switch (inode->i_mode & S_IFMT) {
 	case S_IFBLK:
-- 
2.43.0

