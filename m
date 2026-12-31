Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687017;
	b=CYSQwgbwBWx7SzbF5g80XzNl5NRUhLmLH3AcO3NSDt1plL7pwPg7jnG1UdPlX8+ZhaY+
	 8t+yO4wIwUWY9IWOzPmTRehR9TPIN54lh7zjNSCkmHIlN3DHNVJaReLXuF3GboVGWNHnT
	 gn7b+c1XwsbQA0GvU5VCrW45YBmcycDoYhj5Cc2z3NPdjqphj9xTCFhmPbVVotSRFpE6Y
	 jHXrAB+xQu9YmIAeFgV60dcG0ThA/CW1DDfTMidNljPERlBwBjpwXuRy4hurkWqbjX8cF
	 kxhgb8tA4c96SEhJZ8ov2tSHAcsi0OI15t7kyyGsqkRDuDlf0fWRz8L7Cx7DVOTSFfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GkcGGIZ/U924stls5RgQD0I90tY2sAODz2NMG1oK5Es=;
	b=yTlCgnhrAuapIMhMWBPN9KyP9Q5J2VLep6f4bUiRw5fXVylaHISi9HuV3DbQOuLjUi8X
	 25gQiiA2HxErtraGzq5D+B7QXmJ4Zf7bTWUqunn7auZ/P9g5Ux2DJwjBdb0sOzZdrGKmW
	 ClZ4NhUL4R18wABy7bVLJ8Ygb5QMBxIWA4w8CRdAm1LEGSuFTxI1rxfQUSfNtRvcJbACp
	 wTWRo+/Ryisvq0AN+SBkA24nGFSnpkg96NIL6l4iK6tNAbnxSYm/EcvzkE7QW3ql23REu
	 7bpxZksXbFA1coLzpsJQhkWImVmndXv7IngILRWyZ279J2lhGTfr3GkOZqFf5gu4AJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMhelOBT;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17290606A683
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 03:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17290606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMhelOBT
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a456f1491so4209562eec.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 19:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687015; x=1799291815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GkcGGIZ/U924stls5RgQD0I90tY2sAODz2NMG1oK5Es=;
        b=aMhelOBTbGEhZg/kq/ci1gmC8JrSH/guPkobebOW6KfzfJ6ILj76Kr+NnO+mawKKTe
         XB4d9/7ADYPa75StIzcCx5+sstzha5n9mjF3SITyFLPeI3i6aIUuKmZwWeH4kazvNVwy
         RpIw8xAllDa5Zr9PhZjKI09UGsMRHPWIXlKi9squrbdODi/GSR6B/nlIcPiIeGu9MNBj
         P0+gb0rl/Nv6aHN3510wxtc871Zpzi5J+9YmR4Onbg1RM1V4OP18QswbevOzeSH5i97K
         w4YMh21ywDDsmNTQlWF2JrF032Gzfl3NOSJtvsfkraUxN0Gzldg7P0AyuVXfoKPfUNi/
         XKzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687015; x=1799291815;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GkcGGIZ/U924stls5RgQD0I90tY2sAODz2NMG1oK5Es=;
        b=0WIEn6UvegoDrjdsict/h3XqNf5vj8wKjmvlPpdMP7YnmqvJQr7VlH4YEfpkdmYEKw
         cOWPrqf6ai09pTVuzxhjPIMFvLi5UBcDrPTbBsnaW55gaDSX8JJcR/QGdU9vr+KO260E
         boPYBhh84v+cZ0QRCdIPiLNSj5urK0BKMkZ68AF45iPvqNBCv79vNeM/9XY7+mxpqEtC
         5u/rhylIH9I0OzJ6JiayYz9h0ltRvH4s8fAXG0pqooOAHd/3twg2flsWzkKaeRyMGplW
         VFXefRms1OLfAVTTaN1cnPKw+hAq+7xgeFVEkEZcdiLadetOw1T2ahvuhwgd3TDBcysh
         VVIA==
X-Forwarded-Encrypted: i=1; AL+hErEgrq1Gb54e0PEShiQS2XWPhTwOHlkDNvbPrSBZ1H54rBR9WOQsXJSKEBtB7SJO52fRdXaRIhWZaR2ErH1R@vger.kernel.org
X-Gm-Message-State: AB4q+uEeTYBIHEdbbCvrnHC8hoOMLQuCymEttMjSrQY9NIp7cq8tPZXB
	GLDTeHtFjOOL2VOWslQOsG3FoKD9gkMR9YgXFCCg1J7pbuhqJnc5ZiwAwi/eFMtdJNw=
X-Gm-Gg: AZFdTZffvMdeYSB2kJIjsU5+yHHoyeZFmf9O2/7k5xaCTWXRDi+oushycbQDi6DXWoV
	WMQd6JreCsle7QngDTVMoT1gucmvk4qG2QNu7skuY852eyqjgUPct+cj4i8AIGhY5uJA4IDFVzi
	2wYNamdiv4rpjbR1Lwsb+KK8h7//SGNaFkVsT85ct7BOdbbvHP6xcPISUiodyKuX2Ix8fVOHtud
	Aws6Vxj7WAYW1fGGCaZJU66x12v9bqaG9XIdy7dtcTqbTMSDV0+pXtWcYZWaZeYF7YWx4RN0Fyz
	Xhq8YTJD9Ifit92xgWKsjBgpd2c4Idc7AIzQCIiTCwOtuqwjjzG2h4mZ7CEMW01FXerGeAWiH/M
	eXTR4DsHwI6UHBcq9d+K4Pb0ivBsrmgDe/w5YZAqBdFAGnRi7PTeU49ATKOy7ecyTluy4wiNFG3
	m7iozcs1CUO0o3otGKhnw4F9fpGWHmJP2RxTkbYsWwOM2yR+KS4FvkpwHkRlOMgxIwgmAHQX3Vv
	p+IO6HA1aQypbjVe9m0KlTdYjLVoNYIMRtlGlM+y30IIFUBtn8zceIQCVaVpf/So9uoeJNGY+3h
	PjDUeJRiNkE4+IzIMAHng4hdR3ho/60DmmZV2v9rfSjZOvqvc81kThVkJFjUtsI9Hk19FBHP0bd
	UCBRYPm0L7u9LLSXt
X-Received: by 2002:a05:7301:1293:b0:38a:cc6b:bb94 with SMTP id 5a478bee46e88-38d472d5fe9mr20066203eec.6.1798687014957;
        Wed, 30 Dec 2026 19:16:54 -0800 (PST)
Received: from localhost.localdomain (144.34.141.108.16clouds.com. [144.34.141.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm49179004eec.18.2026.12.30.19.16.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:16:54 -0800 (PST)
From: Yuanye Ma <yuanye.ma20@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+2dfc4df1c115e487fb87@syzkaller.appspotmail.com
Subject: [PATCH] fs: refuse FSCONFIG_SET_FD referencing the fscontext file itself
Date: Thu, 31 Dec 2026 11:16:49 +0800
Message-ID: <20261231031649.448729-1-yuanye.ma20@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Filesystems handle FSCONFIG_SET_FD by taking a reference to the passed
fd's file and storing it in their fs_context private data, pinning the
file until the context is freed (erofs extra devices, for example).
The fs_context in turn is released from the release callback of its own
fscontext file.  If userspace passes the fscontext fd itself as the fd
to reference, the file and the context pin each other: closing the fd
no longer releases the file, put_fs_context() never runs, and the
fs_context along with all filesystem-private allocations (erofs sb_info
and dev_context) leak.

Reject fscontext files as FSCONFIG_SET_FD sources with -EINVAL.

Reported-by: syzbot+2dfc4df1c115e487fb87@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=2dfc4df1c115e487fb87
Fixes: 75e90557fc0d ("erofs: accept file descriptors for extra devices")
Signed-off-by: Yuanye Ma <yuanye.ma20@gmail.com>
---
 fs/fsopen.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/fsopen.c b/fs/fsopen.c
index c139cec2f1fe..2888b5fe582f 100644
--- a/fs/fsopen.c
+++ b/fs/fsopen.c
@@ -457,6 +457,19 @@ SYSCALL_DEFINE5(fsconfig,
 		param.file = fget_raw(aux);
 		if (!param.file)
 			goto out_key;
+		/*
+		 * Filesystems store this file in their fs_context private
+		 * data, pinning it until the context is freed.  Referring to
+		 * the fscontext file itself would create an unkillable cycle:
+		 * the context is only released from the file's release
+		 * callback, so neither could ever be freed.
+		 */
+		if (param.file->f_op == &fscontext_fops) {
+			fput(param.file);
+			param.file = NULL;
+			ret = -EINVAL;
+			goto out_key;
+		}
 		param.dirfd = aux;
 		break;
 	default:
-- 
2.98.0

