Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827218;
	b=vw80zxPQTlwGpwIxLbxN9ebFES2M59l2y8I/A+UoSN4E9oCKv9j1m2uqRVicvlgoyB4J
	 0rEXuYUxejpBI8WIzpt9iqniIPZR6Nls//MKZwWGSY2pQqjV02uUcNMQqfSpVOdMJklLP
	 +iK6coxSroLnGFSU7kvc8u99lF+e1uCN2jbI8cZBQ2mpnwkBZAUSTD61iIf1+u975iDTx
	 GepjPX3uqLJK53qAD7yjys8YcNHvaggj8HfDxvGBArxs2jQiE7c3AvD69ambCN0QW9qzx
	 sLnTJ3R10Rya0TGtsrFHwDEXJp7ASgJuLNdMnIKBO2UNUUphOk2x4UAJWY37pkFsTNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SCtqlBZg4IyRmPFznlPRxd+6XYVRf1tl2yPl+rO2wj8=;
	b=npZDbB6Dv0j13ewCVKKzJfuKEQ0c4aQezyEv4WOb6/2FYA05pQg7IAMIPvhzP3W7rsff
	 g8/NsadmIz5DSxFLXNXpYXmXftsAocFYQS1nZQgUf9gxFimJnhVzr4subyosz/9vbgHra
	 FTb+iZwbuxikpbxfnaxWyRYErWzANcqQmcYZUhwaKwMB2fmm9HSqcqmwLix4Ws3jjJlqE
	 iQFQLR6gCRc32iefqGY2xUHOx+CSSC66YPDV5mj7bBuFSSuplut0PH5PcUu8XbMLz3ls/
	 fl47AYUeBHqh+zfBrbGVpXtqlshURL8F4HtWv246X7T4ySO46R0bvMq6wU+D9rGNgPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0IVhwKu/";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2FF606F7C8
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 14:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB2FF606F7C8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0IVhwKu/
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so757495f8f.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 06:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827216; x=1797432016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCtqlBZg4IyRmPFznlPRxd+6XYVRf1tl2yPl+rO2wj8=;
        b=0IVhwKu/fmYwgv38tQiqOaJ4ZozeH1ODE/o21aIsBmgAvRoYF06C6o6PcCeOUlRJEu
         Kd/2M7lm5umedfxj+XKrQMmMPtLW9HIO9LG/qAcqDMDesrH+LekPC+UzdUebOkZ9pOGn
         7XXIYIwCXPjAMNRj9f5IhgelwYVppdYU7MFe5dBYIB5X3CIEdNn3W3gFGqe7S2MdDOrJ
         CDXZ9LuHnx7yFONaO4VVnmQkWC4Zx98/bYSf2UnuENW4Vp1Qhha4RzMhxBH9mHoRcoAv
         b6sBeG6p1qm8RRLcGCUO/9tVlooQ0dbKzO/9Alycm4Yk2hs7wVdNxrvHlo99dUIj8oAW
         Rasw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827216; x=1797432016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCtqlBZg4IyRmPFznlPRxd+6XYVRf1tl2yPl+rO2wj8=;
        b=HMK/jdqLSzMAgkim1bb+udjHD9xVyav+fTS24dym6ycVqZAZmYJaSshjdiUa/+cYYL
         0k/xvY0sy/h/phuQYN7rirpvh8AXLS8mSIC+lWkKjD0qCUerFGMi3GNCHHaB09sNyP9B
         33ttuDln5JE40rokMni3ruu51yQD5xCdQgqAEv2nRzVTW4MU29+359sflvHmK39xHbC7
         lqXRsgCyuyKjgXM5t+jE0NoSv8qgMFYf//TmHfZcerb3U4DJ3zXbkN8RQHttkb7dQx/Z
         PalHcBchimE2N9nVn6I3SFWKMsChnhnoK6W7AHQ4l+IR/DCEtVecJZaLIXw/iqzhq5Dd
         um5w==
X-Forwarded-Encrypted: i=1; AL+hErFbE0X96MkCr3eAFrCrif3mv37GGOwOe5dOjyUWHxq/mGd8ObHYqaZVxViH89Iw2jwRVYLNUhZSjwE8LrO5@vger.kernel.org
X-Gm-Message-State: AB4q+uEOepozbETpXnspaAw7qe3w1SO5ZaO/Il6eJj1xpmnpCrRNIulU
	zytZHr7yiPFumAk/GrDEDn/aU51/w01ZqgfGJ3k6XoP+aTtbXDLBgCcL
X-Gm-Gg: AZFdTZfutHbrAjFPlycPY6qwJJU5eqiVkfbluVK4wTVAYw1y+DBdJm8mYn/sPZJQDI8
	erRJEDof3fbzOqgK9zx9mySc4QozwY30A37/HfaSNBO69KqfTDpErHL9IEoxPwxnvTY6td/YXKL
	sWZZUiBLb4lCevuQuEwA7etc/tqxHGgV6fYD5uW812b0CZWtn9NNkU2wCnyLU3yqRjEVlpVfZWs
	BoUgI7S+IAScsA0bO0S/0cPg8+q/ZhVp5O6o4yUpMWSosD5ucVZEGmDSCxv4cuDgcOrUdg/MDjG
	JmvBKS11nGW5IcBDLm5COqxXRnEhmaMPxzAasyd3StCFLEfPUN8NAEE07polNWQZoxo+wnapwnS
	JtU/kc7D89+2VX1/YqVXuSWtKZEJnhBQlHLUZv6tD1v4r/pqnb9qjNzYAJ6XuCOiBOR1HDoyXGj
	K96xUz7rlS/th6u7E19utmsyYealY0XgUXzYjcBsOZdla9bCIk/fXvplgk8r/PUH0JYA+5RWE35
	IX23g5YNa/N+coU+6Gv9kp+DwASFwSmt39CQraotkKHGEZ78GuhNNa/Dm3koK7bsdNXGcM06Dqs
	Bijj7lypDBXY6S2BCsDiqkRJ
X-Received: by 2002:a05:6000:299c:10b0:4aa:6e52:23a9 with SMTP id ffacd0b85a97d-4e0487984f2mr4190490f8f.15.1796827216050;
        Wed, 09 Dec 2026 06:40:16 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:15 -0800 (PST)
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
Subject: [PATCH v8 08/12] fs: let filesystems report fileattr masks on get only
Date: Wed,  9 Dec 2026 15:39:47 +0100
Message-ID: <20261209143951.211723-9-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261209143951.211723-1-koray.fra@gmail.com>
References: <20261209143951.211723-1-koray.fra@gmail.com>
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

Add transitional get_only_masks selector in file_kattr for filesystems
that want to advertise their masks on GET but don't want to receive
masked requests on SET.

No user exists currently, but it will be needed for ocfs2 (see the
thread in Link:).
Because it's part of the VFS masks architecture, add it now.

Link: https://lore.kernel.org/DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move overlayfs handling to the VFS masks patch and drop ",overlayfs"
  from title;
- reword commit message to reference future user ocfs2 with link;
- clarify get_only_masks explanation.

 fs/file_attr.c           | 2 +-
 include/linux/fileattr.h | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index da149f79e760..a56363299b57 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -405,7 +405,7 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
 static int fileattr_set_convert(struct file_kattr *fa,
 				const struct file_kattr *old_ma)
 {
-	bool fs_has_masks = old_ma->has_masks;
+	bool fs_has_masks = old_ma->has_masks && !old_ma->get_only_masks;
 
 	/* Pass a masked request as-is if the filesystem supports masks. */
 	if (fa->has_masks && fs_has_masks)
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 8dcabbb294fa..724a71287b74 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -89,6 +89,10 @@ struct file_kattr {
 	bool	has_masks:1;	/* struct has valid masks (get/set) */
 	bool	use_masks:1;	/* in-kernel callers need to set this to use
 				   masks (set) */
+	bool	get_only_masks:1;/* Transitional: filesystem doesn't support
+				    masked requests on set, but supports
+				    reporting its rw and/or ro masks on get so
+				    callers can use them if they want to */
 };
 
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa);
-- 
2.56.1.dirty

