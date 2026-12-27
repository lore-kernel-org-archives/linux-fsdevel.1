Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361674;
	b=NAJqhqRHRHWqtsBQU5T6iQhGG/fTlme+Efd+b2fIAMLEExjVCALfblLOl2H/qwK2vtyb
	 GdCGhM56V15R/U7XToqq2qygUhJf7KnFCK8Ohx1R5hYqJZbQvgrjHMYR61yoDTKNFjnKm
	 mJGfHrPEMaM3TbBVcgGoLz9HnKxzrRNQybg/JywTCYmXI6zhk4i4ppMirsc9TQ8AkqSiV
	 mpw4bBk0Uu549Q/qZWFov9JohafLf0i39OCQdDolvp5OZIo4Pk6PYl1luOUvikXMa4MiQ
	 v4wN0aeHdX8FICli8TJ8B9HfTVArMbCN+QiTlf7mu/DaYoNaclQAQmaxwKAri8bFA5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361674;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WJSuflA6INEnvNl808evNtBu8Q6njxYiKMK7ifLuCMs=;
	b=K/kydAQqSzsYMYoMjzj/uFSTYJSSqo4hRQCZXL+Ae58jg93x2buGdoLf3rttrZR8/u19
	 EPCASGL1iKiPtElTCYsqD+Q3J4PWH4RvN5YUKs6rEwhDSCMo1G0v2fuJs07fM8K8CZejs
	 kyMx1DjEoP5VqjyRgroY9SD5NqXNHGFsaSV8DUnD3ovEJp6WL7g5XPrGRTvq1hu7z/PyB
	 cSFEiHbIohLutUY5xmsRFQdA7cPIZ/qI2rkhhJ8N2jgg5Bhymd28Hn/1mW3cR2+vbvtfd
	 BmEYunb02v8fOPVAdGiMUkUcpArGJD+o4TUOMhrc3lkbXqq0T/dMn4xcgA86tk1RdKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29231606A687
	for <linux-fsdevel@vger.kernel.org>; Sun, 27 Dec 2026 08:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29231606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2f7672db1d2so7305925ad.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 27 Dec 2026 00:54:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361665; x=1798966465;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WJSuflA6INEnvNl808evNtBu8Q6njxYiKMK7ifLuCMs=;
        b=Rg8MDEspRoxCIrRN5gBKz07YJP7pfH7dO7prTr7jWcaHP6P7KRP89KWqotLn3/FzVr
         eDtyIM+faXhbwaGwuBaP+byawGBi+usTLsWaNFU7Mt3R8fc8oU/132qGQ+7NfmlQs127
         sYYfXVYOk6Y0wxv8Fa1b5F5FsscgFkCjPTtJqoz6UCM0GqIyHFQ5VHasEt83kfEwN8lc
         qd+lG8RTBX9YkvW42J0ac8fArbd29l19HRJzrWeiJ2xl+ncWtHlUptLPRVMIrauDxtB1
         Q8dgkevm9OOj5128i76MR//uHutt03URHYzX78Oc70rAyiE35PvlArd4hWNcbqWx+9G0
         9o+Q==
X-Gm-Message-State: AB4q+uEXG1UgOxsCSa5fm/McikOtugHLI/8XIxNPxJke6/nDrk5o4s36
	ewnJgfLFnnU56Pgpt+5kKICnjZemq5MwU9x0FtJYVzMfQWONTZrl8Ix4
X-Gm-Gg: AZFdTZcACfqyqujTWp2af4YLyhhhWwTQd78ogVLazGx41lU4Sjm0YrVeTf+gBpKMliY
	lUHHw57/HV5fGyhywbKU9Ia4iips+768L9ozmqZQQSjPupXLbGmuYPCmc39sstL+wJ2JO4pulKP
	XM+T6pKlAh2JCQicgZ9thry2wNAjZSqYU48DlpTEmyLASu8cmC4Mg1BmOlriri5MAjjN3y1QEEx
	TBhdyV8ytttCA9iYub5HClQAzHc/YKEKOGV0FReLccN8xkr+hQjWfhWG3cEMAO43aCCMt/cvd/D
	uH3ksXZdYbo9W3CoMJ4lU0Om/QriAQfhZZhdNd6G6/eZxI5GZ9ejjceMYjxwsRRQGGEoYduP7Cy
	kiDYCHR4rUroV6rwsBT08JDwNPgVr1rN2ZUjNdEAWYiC7qMSolAyLWA2Ku6nQigKhj7IpD0pP85
	32Xnh0LjSaD6NOKYkxyTKc9BAF8mr348EfPo+TR0jfJEnOn0ANTxQ9UJNkUcm9qPfmc6VYFTFxP
	lgMGhlqyWB+Y7+SG37dn+iMSlOamINC//F3edk2IHl9nWndnUhpLZk/RY68VIT5iQHfu8Z1JqqB
	foZES7tWr8lBNPlzvRmyJqNz7qSxPd37cNANopWkCz4LVFTw5Fw=
X-Received: by 2002:a17:902:e811:b0:2f5:33bf:1f0e with SMTP id d9443c01a7336-2f77213c462mr103771595ad.13.1798361665376;
        Sun, 27 Dec 2026 00:54:25 -0800 (PST)
Received: from [127.0.1.1] ([103.142.140.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7e3ea3a54sm34885625ad.66.2026.12.27.00.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:54:24 -0800 (PST)
From: Y.f Chu <yifeichu24@gmail.com>
To: viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, amir73il@gmail.com
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] fs: validate truncate before permission notification
Date: Sun, 27 Dec 2026 16:54:20 +0800
Message-ID: <20261227085420.3001686-1-yifeichu24@gmail.com>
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

vfs_truncate() currently calls fsnotify_truncate_perm() before checking
whether the mount is writable, the inode is append-only, or write access
can be acquired.  It also breaks leases before calling
security_path_truncate().  As a result, rejected truncates can notify a
fanotify pre-content listener or revoke a lease/delegation, including when
an LSM denies the operation.

Run the path truncate security hook before any of these externally visible
side effects.  Also preflight the mount, append-only, and write-access
checks before sending the pre-content event, so requests that already fail
those checks do not wake an HSM listener.  Drop the preflight references
before the event: a fanotify listener may need to write to the same
filesystem, and the truncate must not hold freeze protection or inode write
access while waiting.  Repeat the checks after the event to cover state
changes while waiting and retain the existing synchronization around the
actual truncate and lease break.  No inode write reference is held while
waiting for fanotify, so the event cannot block lease acquisition.

The event remains before break_lease(), allowing a listener to provide
pre-content data before truncation, while lease recalls only occur after
the LSM and fanotify permission checks have allowed the operation.

Fixes: 4acf3bc76e52 ("fsnotify: generate pre-content permission event on truncate")
Cc: stable@vger.kernel.org
Signed-off-by: Y.f Chu <yifeichu24@gmail.com>
---
 fs/open.c | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/fs/open.c b/fs/open.c
--- a/fs/open.c
+++ b/fs/open.c
@@ -89,8 +89,29 @@
 	if (error)
 		return error;
 
+	error = security_path_truncate(path);
+	if (error)
+		return error;
+
+	/* Preflight without holding write access across the fsnotify wait. */
+	error = mnt_get_write_access(path->mnt);
+	if (error)
+		return error;
+
+	if (IS_APPEND(inode)) {
+		mnt_put_write_access(path->mnt);
+		return -EPERM;
+	}
+
+	error = get_write_access(inode);
+	if (!error)
+		put_write_access(inode);
+	mnt_put_write_access(path->mnt);
+	if (error)
+		return error;
+
 	error = fsnotify_truncate_perm(path, length);
 	if (error)
 		return error;
 
 	error = mnt_want_write(path->mnt);
@@ -112,7 +133,5 @@
 	if (error)
 		goto put_write_and_out;
 
-	error = security_path_truncate(path);
-	if (!error)
-		error = do_truncate(idmap, path->dentry, length, 0, NULL);
+	error = do_truncate(idmap, path->dentry, length, 0, NULL);
 
 put_write_and_out:
 	put_write_access(inode);
-- 
2.47.3
