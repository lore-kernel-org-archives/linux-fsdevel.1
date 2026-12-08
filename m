Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751975;
	b=Tae7eMLacBFr4HjYy3jKkMCUBWmQvKMsZAFAWis5+jBLEzbuHGR4kvg7NqeOom2aAn/f
	 CJ3XzzVnw06gCDbDB/jhap5U96YGUjLUWA00WeJ88ja1YmBphoPmpbSmsjYHJk0swFza1
	 SFH6uco0Dyg4a4BqGu/88TLvNvL2WMGmPAylbcyPfl4WAEo/pdcdluIAOsuAEL5XTgfk4
	 xFFBKW+fl2ufmaZZyAMq1U15r49pODISbQgx/idSVFjXSai3NIDI/QzSOz+Q1WrkW3PW5
	 2hkFAcWPlwc7eWDYwDiPVPdvfg3Hs14ralWkCHYuyTe2hl5Deqgr6Gecg29GJ8tomAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
	b=GP3WUZ32rp9m8Zoc9cff4ddMvisSPQvLxryma1psuu60cKNMiU0egZqyDmNCTCc0Eu05
	 BrSmd3VJigITude3ukBM8mRlSzJN++PaUbG+++3vgHuPhnagBBDN1bHZiZaY3kstLvKMN
	 e52gHBaYROrgTfDCtpDa/1oTuMWQOdOB/Orko06pnlbEqPbFX8FED4MH+uDISK9FnfJLC
	 Upm6iuKLoDg3srZx1fKb6fpl1XS838l4OBPaELpabVcPYSl3RqHPr2RuEKsyaDPd+RKG7
	 nVkzUyKUKT+sOh1FI06qaEUrP+UpUGsWBAflXngWMwGivc1xbdFqJBo4B43SKLtE0Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pE5+DJk0;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC438606A6A2
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 17:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC438606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pE5+DJk0
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so116993f8f.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 09:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751973; x=1797356773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=pE5+DJk0BQMo24t3kXj2Jc+TOTzYmvKsnudeTuGik0BAhRObb75YTVUl7mqroMfLGj
         hS/VYt2FdEpMfxybV/FXooRyOx70tSQQ0MIw84x+hYO9Tlfq6BIkWVuQji8Cw4v04CnR
         Z0EIxqEdyw1PLcJ5pj4y8lRdfB1vrPWTwENU0N7DII26yXdFhTxrXilDeo/JgR4e9fj7
         F6O4idCsMK1AZG2PyGqX2zSxWV0dmdz48yNCAotwFtKvRMchQ06jtkCcree79+CuKZYJ
         6KHF3FiQy9unHJVyjKxlIX7PY+gks4TzPxrHqxzH80rbAY0s7rFSPXCoe95LmubPgDmD
         L6+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751973; x=1797356773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=SqZYanOwKjPNChdgMQVqmbdOqa6wxhV8bimmiOH/Vcv1AGNBhyS8RQNXxIRcFJ+o9I
         CgbjXfEb8/84zM6NvCh2EOI7s3tT0S+pYotAx6pnC7kZXX8I8YDjlhfJ22m6qkGSaO4f
         rX4O0G+xMSltFN/ebC+tU0UyY6GfllgxQOwLh01yUpsEIRfVfDf+F9gRSME7z2iWAkuj
         67SYe0NZMfK8j2VtaUVfsFzeTjVfyJ9HJLakwnVNdbEdTp+WrV8BczYgGeGl69gCrr2z
         Z/DFucm9UCSnpkwvE4MaVNU72BR9B8sXn01TXYP7sUpTWZsw3Ydm4gXvsS47IyJCqMI6
         LEsQ==
X-Forwarded-Encrypted: i=1; AL+hErEB6F2w8gVucydsuX/P/4xpka+n32gprwDlVdCwLeNyw6jpb6Sl5Un5V5v72Re54MALt2hOLtPL2+hfJCQu@vger.kernel.org
X-Gm-Message-State: AB4q+uFDETtzEDHymPc/6qJGC8nC9cwPGEnhNYJs7qe4rxPQIoTv5yx7
	PNnBgLoysel5NmiHoWPfIT2QH/ETu8hJZu4rdOoUogv9iMfELWlrfZWf
X-Gm-Gg: AZFdTZeclD/WBoDTRz06kqvWIM2044TgK02e3tcrTG4ErAYBFBwGdsfmQg9NpHZQ/8r
	h2jLOTS2sryXaDU+YV3/jS3ePAYRNcuWvTV4VONZbUrIqndkhDZLKz9dwesjhxQPJkj93XlvEU+
	ErE/OMUygL34hxPaf4ymI1QDfU1ilya6996lzA80xZFomWDA4u2ks9EDQkhQwqk8hjE9qRjlI8N
	9CTqSTb4JraBgrf2H7WM/cBiJs/WfGWeKXETfL1inW/3X7/qwkMcwBX9T8yp2n7b1gK09zgz2it
	BHddugnUJzxGhpHT9l/b6mB221NUMNpvTh4puKyUFP2Q9gEirNLq67VJSmnndxAqVMqWZkPaZKI
	sLTCLijLdn2aw3KhfIcRwExvkyqB44+8nM7uLAKsNGett0J5/O7M3o43C3B8KvDScRsP0oKCDdw
	WpL2QOFMi7eY1hoYdhJNBDpnCq+3ixi7yVYcsjxT4kT8AZO77GosSXRnVpV+GeC6oZCAMTM0rga
	Mk9gPVZnMzhwIGFuejEMtKwFOJ3L+LSBAMQnlNtPEZUibdkXj3BjzuCCNRog3AnhupPQL8IH4kd
	gKX0pQbXYw/AF5yyQ68SWpDXm8AVu9OmoUN2qDIJ5Uvhrg==
X-Received: by 2002:a05:6000:290c:b0:4aa:874c:a1c7 with SMTP id ffacd0b85a97d-4e04aa15cafmr105722f8f.43.1796751973383;
        Tue, 08 Dec 2026 09:46:13 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:13 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v7 03/12] fs: switch fileattr_set_prepare() to xflags and refactor projid check
Date: Tue,  8 Dec 2026 18:45:48 +0100
Message-ID: <20261208174557.468649-4-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261208174557.468649-1-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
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

In preparation for the addition of masks to the fileattr API, switch
fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
xflags and refactor project ID value check to be cleaner.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- reorder before fileattr_set_preserve() patch;
- restore fscrypt_prepare_setflags() flags usage and add TODO comment;
- move xflags_to_flags() addition to the VFS masks patch.

 fs/file_attr.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index cc1621d3b710..a9a9b1c0f1de 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -185,16 +185,18 @@ static int fileattr_set_prepare(struct inode *inode,
 			      const struct file_kattr *old_ma,
 			      struct file_kattr *fa)
 {
+	u32 changed = (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXATTR_MASK;
 	int err;
 
 	/*
 	 * The IMMUTABLE and APPEND_ONLY flags can only be changed by
 	 * the relevant capability.
 	 */
-	if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL) &&
+	if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
 	    !capable(CAP_LINUX_IMMUTABLE))
 		return -EPERM;
 
+	/* TODO: change this function and its signature to xflags */
 	err = fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags);
 	if (err)
 		return err;
@@ -204,21 +206,20 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (current_user_ns() != &init_user_ns) {
-		if (old_ma->fsx_projid != fa->fsx_projid)
+	if (old_ma->fsx_projid != fa->fsx_projid) {
+		/* Caller is not allowed to change the project ID. */
+		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
-		if ((old_ma->fsx_xflags ^ fa->fsx_xflags) &
-				FS_XFLAG_PROJINHERIT)
-			return -EINVAL;
-	} else {
 		/*
 		 * Caller is allowed to change the project ID. If it is being
 		 * changed, make sure that the new value is valid.
 		 */
-		if (old_ma->fsx_projid != fa->fsx_projid &&
-		    !projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
+		if (!projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
 			return -EINVAL;
 	}
+	if ((changed & FS_XFLAG_PROJINHERIT) &&
+	    current_user_ns() != &init_user_ns)
+		return -EINVAL;
 
 	/* Check extent size hints. */
 	if ((fa->fsx_xflags & FS_XFLAG_EXTSIZE) && !S_ISREG(inode->i_mode))
-- 
2.56.1.dirty

