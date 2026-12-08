Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737375;
	b=qIcY94b8Fo73ennzN6W28gWD9roKzJ4f+cMpqQXoIGjfhbuC+xV/jiriEsjXlfTj6NH3
	 8IPtvkzGHDNsIW0vMaf0txHDTlhIIHKJ6IJ4j8ZiaxCsbUM0dniksKrs1kY1KAS2xxouA
	 fS8wSDD55Xoit4FhgzrqFC6XIgl/Bew2jw5vDqfddtvjz0gnQa9yqQlq/P7vSl87lLYfL
	 dJP8iIOIAA+G98JgrNkIZK9ZYhPduitTl16xqkoru3USShlf3+E7YKxo8LVYXxHEWvIR5
	 f0tV7xX0mYZWFMrc1LKC8BJg4uKGmlNSAzLnVkeTpySmektBFIus6lrVbdyzh990blQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6G+pO+u2U2yVUbQcNjntcrhvL0BIfEZU44rV1//kpdY=;
	b=R+7XNDsj9v4rZIwToCXfgRGRUUMzN46AWjsv2jiMdzJE8VdcBp8URHMKLi3oTO/2A+aM
	 bbeO3aMi37vEqH4NbTVWd+1pJ+qpdHLunQVTdNLmFZWBWxjelT540aqeVkdKqnY4QvgRb
	 gduqCWxgoF96fTPK4in6NImImZgCbWD6CkJfxy/CJsKwGW57TGKqln7aO56ZtaoMwy0L9
	 UlJ8ABqtBcV4DthEHEjeiX21Fa/DjqwK54sDt68eKkZ/RFVbeqzggw/3VnwodzRoSczmw
	 zfwuP1qleFxkH58dp70+CpGsKtHrOKrP8Z8NzFD6neJRf75kUmNtyeeyl35G100BkQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mocxromD;
	arc=none smtp.remote-ip=74.125.225.65
Received: from mail-wr2-f1.google.com (mail-wr2-f1.google.com [74.125.225.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CA3606A32D
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 13:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85CA3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mocxromD
Received: by mail-wr2-f1.google.com with SMTP id ffacd0b85a97d-48e3465b262so1031437f8f.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 05:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737374; x=1797342174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6G+pO+u2U2yVUbQcNjntcrhvL0BIfEZU44rV1//kpdY=;
        b=mocxromDSXsxbHf5DEMSw+qLTGqDQgohtSUGXmY1JlNG40zglOzVwK39WjMj/XBdtm
         briQOJnOPmN73dCNFw/32soJK1232MK2lvChOcLcH2KjWqw+C5hYx13q694ymOopsBTG
         4AIcIgLhPb+2Km4e9J9LN8eTHJ/p/nsoXYA7wKlbycZZ4quZBJQx78FabaTun8kS9F1O
         CaAPEekgwdGvjop7bAGSeyfuFEbFEyib1j7JO58r751SSPGeTtcC5lf9DQYAXrkKEYWL
         yvy+npV+N/wyjDHa4pzJEfWv9GU8Q+hR34QfXMWrXj0GUrSBDEgCIDbTPhrK0uRp7iOL
         1tlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737374; x=1797342174;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6G+pO+u2U2yVUbQcNjntcrhvL0BIfEZU44rV1//kpdY=;
        b=FtPj6Pv+D2OnrTvT4oaGCK0JAFiPyj/3pY5yQQ8vPPFJw2LIVs8oc/1DB5W+3OGWr5
         bZ4XxY/3LIGCIGlQc5ayDvSD5xkwpz8I26PjPniE/1lrkoxcGnCtbF9ZiI8KOoQLwpp4
         vT58vkSYjWGgXKGjz8WJYsI8uGVnVyGszQVqfMPi1yRG1sAZOgFcyU250cKuRlwViGPr
         UWseCxG46UlQuLPV+KzER9n8sC3NPsUX0pl5myN58bJxPoe/eHUxKnHVKSgunzAveX0X
         b5JAYAEzYC70qql+XzfTNCHojHhW0epbilHI9NZLL4Hjq8bsEIMiOtB/cuEMBXFCDH3F
         GjGg==
X-Forwarded-Encrypted: i=1; AL+hErHZ3bMo+rZeMXZQ29PEhPWAfnERwlx7Yg6KVzuaQgeUIraHcec0aEne7ZHd+gRnEsaG0srsgOihiNcan9pe@vger.kernel.org
X-Gm-Message-State: AB4q+uHGBjg3OnRp34lCeqEC8l6oibBjcZQBPep8hxIAxpRrjTKluUP3
	nyJLnmAoktZA77sGtdCjgULijOkrtdsb/6jMN1XNIyLnxBHYNDHsHpht
X-Gm-Gg: AZFdTZfLMOsimi6C3GA87DVEaxFxqGkibZMf51qC2ommomMipf3S0+ij6e6y93Rl4Ht
	UY4ZlRR9Qu2n/Zlpvy9+ZmywG0Jbtg4oqscZ/X+d1DaWIVN6R72buyNhHpdJ0nDbzvD27JJ0oTA
	73LXnWRNtc1tga599nBULLZQ5yPCnGkDbC8lCISCz3m+Zu1g//qdDZPB/dEFxwF7Q1vHYvWjoXY
	fK7UugAE7wJNVPT6mpSSAsD2M0PLSp+U2sBqHV8Yn0M1FZve1yf0P1rO+Z2/TSy4+waEYGnsL1V
	aJ2+/Tr7TQ6j4fD2ta3hpMfpVnyddn1TTRwOBo6/OwMgYhTeTpbR4web9qr6outTjcl9V4lXuKe
	Qc0TUe++McSpFIbNQeJomk3Xw+RfrigXvPk5qZKwqkSGHke/oBrs/08bdHd2y80BQrMvA+Pxr4S
	rtLTy5b1n2AIXbg5+BbC1Ccq5G0oHFoleJ05i5JYFES5tBMbYSbiMb7+Y/rFPe7IOPem8Vh2/mY
	dmgVfBNy089O8IBEMTCZz6FkBVfsyPGrTUknQcQ3IPnasXo/dx+Xkxom9Yb5Vm7kJQx+9/LNL+U
	zuywWoQqX34G50Ugp/heJyNrbcElypA52U5blWLadQ01mLpDXcZVypjO
X-Received: by 2002:a5d:5f8e:0:b0:4a4:14db:233b with SMTP id ffacd0b85a97d-4d1e7b83b1cmr29110311f8f.12.1796737373844;
        Tue, 08 Dec 2026 05:42:53 -0800 (PST)
Received: from barros-lenovo-ideapadloq ([2001:818:ea89:7900:b672:72b5:959d:7309])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm32133011f8f.35.2026.12.08.05.42.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:42:53 -0800 (PST)
From: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Giuseppe Scrivano <giuseppe@scrivano.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Shuah Khan <shuah@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	linux-unionfs@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Subject: [PATCH] selftests/filesystems: expect EIO for missing overlayfs lowerdata
Date: Tue,  8 Dec 2026 13:41:31 +0000
Message-ID: <20261208134131.381639-1-bxrrosbusiness@gmail.com>
X-Mailer: git-send-email 2.56.1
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

fuse_passthrough_overlayfs_metacopy_file sets up an overlayfs metacopy
file whose data in the data-only layer is missing, and expects the
lookup of the data to fail with ENOENT.

Since commit 0d5e729c515f ("ovl: return EIO if the lowerdata is
missing"), overlayfs returns EIO in this case, so that the file does
not look like it does not exist. Both fuse_backing_path() and open()
now fail with EIO, and the test fails on next-20261207:

  pseudo_backing_test.c:714:...:Expected fuse_backing_path(fuse_fd, "/tmp/merged/file", O_PATH) (-5) == -ENOENT (-2)
  pseudo_backing_test.c:717:...:Expected errno (5) == ENOENT (2)

Expect EIO instead.

Fixes: 8fe55494e59a ("selftests/filesystems: add backing file tests for pseudo files")
Signed-off-by: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
---
The two commits come from different trees (0d5e729c515f via overlayfs,
8fe55494e59a via vfs), so the test only fails where both are merged,
as in linux-next. I'm not sure which tree should take this.

Tested with virtme-ng on next-20261207: pseudo_backing_test passes
17/17 (6 skipped).

 tools/testing/selftests/filesystems/pseudo_backing_test.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/filesystems/pseudo_backing_test.c b/tools/testing/selftests/filesystems/pseudo_backing_test.c
index f45bb014a374..5e1ee773e5f5 100644
--- a/tools/testing/selftests/filesystems/pseudo_backing_test.c
+++ b/tools/testing/selftests/filesystems/pseudo_backing_test.c
@@ -712,9 +712,9 @@ TEST(fuse_passthrough_overlayfs_metacopy_file)
 
 	/* Nothing opened the O_PATH file so the data is looked up now. */
 	EXPECT_EQ(fuse_backing_path(fuse_fd, "/tmp/merged/file", O_PATH),
-		  -ENOENT);
+		  -EIO);
 	EXPECT_EQ(open("/tmp/merged/file", O_RDONLY | O_CLOEXEC), -1);
-	EXPECT_EQ(errno, ENOENT);
+	EXPECT_EQ(errno, EIO);
 	EXPECT_EQ(close(fuse_fd), 0);
 }
 
-- 
2.56.1

