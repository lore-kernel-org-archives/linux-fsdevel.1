Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403256;
	b=C83/gNRfJm1h+nC2TAfI4veDxDtBvKFSeOTFHxv7CZajIby5C/fuZKKK2MStRTGq6TVL
	 2xN7Zsrhh4KiaaKTJbPv41oTo7LJq0DxENDh1vPQ5rzIoUEBdrx0ou5mTgGgKThikwrHL
	 zrBoz1r7230KIRKDzIbqBAoaP091SJq/NblTj4rEqvwrqXI02WSCKmXfjZwmFkWnjfzf9
	 pJullAO2DWh4DBDqpIttBS2Fq87EY2OI0r1SVfCYEGOoAmIXyS6l8DzT3wLwJFTE8Mfyf
	 QR4aolskquBkXBsx2icx6ftq7K6ucH1wPJlsjPZI1jBLH+9ZvkfWc57U/KKkettoNqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4XJkl/bhFUX6rBTCkFaP6BYvtQZANitPiswP8wQaVn8=;
	b=2xRi6nAlhK8G8fHfQ/u3WqI2TezsAV85ZWFOGdFcKER659jY26G51weC11e2jjwkbWDR
	 Q5gNLB5NGLHtNQVSvi6IsWSmPIFfr3+4JX4z5Q5u5fZVac75tVaiuKvQNSnAFHZ9x1Eul
	 buOQqJALeFILdlCbl7LndyseZzjvcDKWrS+wLbrKt78FQ4VD2MSOogYr90+YIjYHwvb/7
	 57URSHG5QVwWAZ80YZocGO3fK2e2V+6CtbYkzYVODkM43TOMbihZngINM5Bx4tdIIunrx
	 A7udg6OwgBWpNEQqUahMPq6G8sXmjjEPRnpMIqIGNfcrWjXuBB2vb/Z7Q1tgGbQmvaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTK5tuh2;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF16606A31D
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 06:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FF16606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTK5tuh2
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0621eec70so14669725ad.2
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 22:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403255; x=1798008055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4XJkl/bhFUX6rBTCkFaP6BYvtQZANitPiswP8wQaVn8=;
        b=mTK5tuh2Gnf34YPT9Ysxpt2fDedwFPLQPHiW8gILNpKJygwImKiJxtEQkzq4LzbkQX
         Vv6ms8bFPNU3HHk5d3xvzPeTyN1OGqaMhcESOg0DrABaUy20JAbeAz0fZDKiEMauPZ9D
         tIhqCYM31jehXsERhPkmAoKNnNUDDJ//Pi/LuaECP7xyfWyPwiFJuToUniT48AKRsP7y
         /6TV887Gga52Q1x9JS3Ui8PCSf4Ac8WomeNUyx++vIH18H032Y4B5jQ6oRDdv2EUhOdd
         MW3FG8Q5xzrDmHkEMGHXf2CR8hzbIUFZujhfM/e24mxQlbCOAETK7kMSsBOgjxfUcx2x
         f5qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403255; x=1798008055;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4XJkl/bhFUX6rBTCkFaP6BYvtQZANitPiswP8wQaVn8=;
        b=ie6jMSWjiMuBfBvg7NOdlaD7mPOHTlYPbYKqb4h9nj+UKcfL9YFhddnrm/XRD/hN21
         dEzbAgJtENw+6S0Q2zG7TqDSET12UE0SNODzqH5Qxyvq4uj1dYvbvsOE9HiddTCXc5lb
         pEXJ1tAFJytYKspznDZl6KOZYsl7X2Obp2EZ2jjySam0QyV027GJpC074NCrcS7Mz+im
         djhcJBEhRgCSLS54hK54r3WixK2RtcMyuuI2cKCCkxsu8vByPEdXlMp1hUmwR5SkH9Wm
         93SUgS7ZaCIFdd9hVT9ExzOAQ6tKzYxxit8P85pGiZdUMVGYVpDSqvfM+Y3/gmucGl4c
         U5Og==
X-Forwarded-Encrypted: i=1; AL+hErHtnW29qmPn493XpAE8KOWc0CiT/HtBo2Kgy0GwcT/6pnhVorKZzW+nkuqYPKMs+QSGF6Kfv5hp8acEV3O3@vger.kernel.org
X-Gm-Message-State: AB4q+uFWg6+iG0FiAVd7WJEYo2J1CAjmeP0F0DzBGjbDeJ5UQTniqAWE
	ekddUZmLI6vVzqRZ+Gatp/Sal3FoQWomy2dOgpi2Ox6lVuV0LP40V6ln
X-Gm-Gg: AZFdTZfIINNYSxqBRqANmKA348W+rr13Hz7CMU4QqHH6pX1DArWpR+SVs9yqJkddl/I
	a+YbNA1aoI8qVn2LPs8c4SKJ6e8Jf5reJy0aXUwMMFDaAfvo0iY8MpS9Ixnsb7e7//0jDDglcSS
	xpvvvB6Gy43GiHHZYp35XbgiJFjGt8/ByinKuTnVNJN6mtSVbHPQmzNT0o8Bp1+sPd8NnqJ0C6h
	IzdjHx4RASfmNXTjRHjs1tPCEW4Jff4SpPtN6MJrrmm5eMAaVQtE09MpcaWJpbaENmAj92eU+jo
	J97lWwm+MhSAq+NAwkscgekW4+buU5fNwB5NUPN5g0kMvzfCPpQxrY/mqjowFFkRPbgQn3TjDeJ
	Enry4YGB7dvTxjuAq/YseQcHRb75fxxGhcMqbHpL01RXIPzGAQ67rsTC2vK0q14JxKzamEFnGX4
	Q7H5UNTpxX+ip3xNWQldFwS2z9+6mQrg2f8U6HH9mvVbYreROJ5q7z+btOAFxHspmoTDP3dERF2
	RJOtLKWrf1VOSe++nIVdFa40pbRM/W0L6lLpr6C2j8D4T8e6yXC1r3VfIMfRF4P8Xpj9T7uYmLx
	3cFAlzOMe/fAH1VL4oi/uDh8agFP+Ym8iRtZTvWhx8gxPC8AYdJpSWo7IFhXPNCBePobOCUNiIb
	7YWDttmk/
X-Received: by 2002:a17:903:2acc:b0:2e4:b112:14d with SMTP id d9443c01a7336-2f51ffb33femr14765955ad.54.1797403255210;
        Tue, 15 Dec 2026 22:40:55 -0800 (PST)
Received: from qiwenjie-ThinkCentre-M760t.mioffice.cn ([43.224.245.241])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm33047475ad.45.2026.12.15.22.40.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:40:54 -0800 (PST)
From: Wenjie Qi <qwjhust@gmail.com>
To: xiang@kernel.org
Cc: chao@kernel.org,
	linux-erofs@lists.ozlabs.org,
	linux-fsdevel@vger.kernel.org,
	shengyong1@xiaomi.com,
	qiwenjie@xiaomi.com,
	qwjhust@gmail.com
Subject: [PATCH] erofs: use dropbehind for buffered directio fallback
Date: Wed, 16 Dec 2026 14:40:48 +0800
Message-ID: <c4685429113c5cc45105a83c3d4203db5e92cbe3.1797402813.git.qiwenjie@xiaomi.com>
X-Mailer: git-send-email 2.43.0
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

From: Wenjie Qi <qiwenjie@xiaomi.com>

File-backed mounts can populate the backing file's page cache even when
directio is requested. The backing file may lack direct I/O support, or
its filesystem may choose buffered reads for individual requests.

For backing files advertising FOP_DONTCACHE, carry IOCB_DONTCACHE on
directio requests so buffered fallback can drop newly instantiated
image-cache folios after copying. Respect the backing filesystem's
capability declaration, as internal callers such as NFSD do.

Keep IOCB_DIRECT selection independent of FOP_DONTCACHE, so filesystems
without dropbehind support retain their existing direct I/O behavior.
Leave mounts without directio and the completion and error paths
unchanged.

Signed-off-by: Wenjie Qi <qiwenjie@xiaomi.com>
Signed-off-by: Sheng Yong <shengyong1@xiaomi.com>
---
 fs/erofs/fileio.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/fs/erofs/fileio.c b/fs/erofs/fileio.c
index e13293ec70de..3a410fce0fcd 100644
--- a/fs/erofs/fileio.c
+++ b/fs/erofs/fileio.c
@@ -53,9 +53,13 @@ static void erofs_fileio_rq_submit(struct erofs_fileio_rq *rq)
 	rq->iocb.ki_pos = rq->bio.bi_iter.bi_sector << SECTOR_SHIFT;
 	rq->iocb.ki_ioprio = get_current_ioprio();
 	rq->iocb.ki_complete = erofs_fileio_ki_complete;
-	if (test_opt(&EROFS_SB(rq->sb)->opt, DIRECT_IO) &&
-	    rq->iocb.ki_filp->f_mode & FMODE_CAN_ODIRECT)
-		rq->iocb.ki_flags = IOCB_DIRECT;
+	if (test_opt(&EROFS_SB(rq->sb)->opt, DIRECT_IO)) {
+		/* Request dropbehind for buffered fallback where supported. */
+		if (rq->iocb.ki_filp->f_op->fop_flags & FOP_DONTCACHE)
+			rq->iocb.ki_flags |= IOCB_DONTCACHE;
+		if (rq->iocb.ki_filp->f_mode & FMODE_CAN_ODIRECT)
+			rq->iocb.ki_flags |= IOCB_DIRECT;
+	}
 	iov_iter_bvec(&iter, ITER_DEST, rq->bvecs, rq->bio.bi_vcnt,
 		      rq->bio.bi_iter.bi_size);
 	scoped_with_creds(rq->iocb.ki_filp->f_cred)

base-commit: 43016d65d95cc0b3033f3eb46b3b2181f6c71cc4
-- 
2.43.0

