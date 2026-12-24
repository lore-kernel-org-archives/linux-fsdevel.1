Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074963;
	b=De8Ia4ZxA53OP5qbdYvYg5HRPdgwRwfOTqpVnTnCgAC6DpjvzBYkF7yy+3FaA1euvMxD
	 H74dxt3ag5qMjFFQg35NbbwuTQwvR4fUuFWDeMKc1gsr6T1RVh9i0U9T3lOUz2eE6vmdQ
	 2EZdLI+HIBWpiCs90wxXx8NbLJDE30fiIjm05H/7PTWUlJHel96c9kevw0hzGWfhmaX3u
	 sGjXBa9Qh8wLGMZ7I/cOn09TwwKgq8XNWPyU1QMZoaxMBMdDRjg5Kpzy1XQTeoMTuYjv1
	 8tWBW6JTgA6gInxiPY5S0ieLkMjn1xSuQGUt5P6SqsDovHgMgSagVEWPdU843BQ+tpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fOCuiH/EjMBb2z6qzXPP5NRcsJ8cnTOoIGUjUbjsX/I=;
	b=VuENNwLOeOy3OK6APXLDqs/5Aaj5WhYsipIulaU3Gj/MO7MJNmpqyV60Sc8qLl+bGjY7
	 H8hv2ocoimY4UwlTRnIUNnGhPcDjCnfX1AGOlhpNlk1A2qgoI9963DnPjrdy5kiQX7ikv
	 drMBwGlJb2ILtTAHHURt5wDukUpaVJHMRmeHounL2uD1ftoGezZ05bIcRoHmc+6ryiWg2
	 yQnVaYynHtj2BwtlGDG1kRYZ5l+xvpYm4lYM36LUrf4jy+HYEBYmxl5ySc/9+LF9TAs6H
	 Yui1Zu8x/OB0TRtN2pHQn+EK04m0pPQRmmzQAlxh0nmq+yzg37/ROpOkDUvtoyInqVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qL372Nft;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CCF606A339
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 01:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2CCF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qL372Nft
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2344912eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 17:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798074962; x=1798679762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fOCuiH/EjMBb2z6qzXPP5NRcsJ8cnTOoIGUjUbjsX/I=;
        b=qL372NftOHhE1ITCaR/4e+WGGTcETQ+dS7C/zQRiWkmP/8F/+oT3C/7JarpdWy9nQd
         PhZJ8pKT6w0WgKUX//saiR6CylcHiid/fUkNtPKYb6sa+Dxrvn+NJyuY9gbVaTWphfpW
         2LJBAMqQCpp+t6amMyForpn4j8WIluz9AjYhu/qQvboSBfeyisgtW+PjJnZKtjXGxXPJ
         pV/vG4rG4xVU294K4M3Od3PZLj/sKELOGZ7zllJumHEazLg4XXIPDPTpyhcZL9WcTu4V
         UhjVwoW1JjlS5DjvZGuSEv3GPjaKLKEyBcHeI5b4iyqwZwv9T8VW9pV6/m/0hREhI99j
         Q9Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798074962; x=1798679762;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fOCuiH/EjMBb2z6qzXPP5NRcsJ8cnTOoIGUjUbjsX/I=;
        b=XaI5btvHu51ruitrqADpGsHByXxv0RkcxJ2ISDpnWUcIu6Ego4d+ogJtrpPAqv5k0o
         oF91qt0m3DXBEhAkrAKE8dTAOwyjubVZx4gFn8/Cv3N3KlUCASCQiIj851Mw+dStpcOF
         VaV15JodqsXgsSeCeNmBneJkONOFzyGTfMX55+YLmg40kUppovui1vPlWy3AmjkWwFy2
         5E3QCdRM9vkhWNtERsQij84V8ZwRMFfCl7fnGiUGwJ6KD/MgTtVbfQO9frx07cb0JtzG
         jVpI+SM/lpv4lnvnKMF3xhuhgALHz03ZXzScCc0brcPwjAzMo+aF+osJH9Yr8gcasBFq
         n8ag==
X-Gm-Message-State: AB4q+uGuE+LxyNWdaYSPizj9gGOlxOsaArEheJ9HjKiTQQLKIVf9d2Us
	cCgWJHcUOcPTfyRBKXO8aOFAJ6UXc/KsWTznsZT4hA/T7F5OW0F5IccK
X-Gm-Gg: AZFdTZdeCB6jZ+dxij5l0hX3dmynVroOYLI7GggR8azEDIcbv0B/U7tUQ1VbY8ZPuNB
	EDaqXkSJYnTv6hqo9ooucc9PmTPa3nEVUk1Vs1bat0tsV2UOHwygu9qRzPpBlTJHkCqVRQ1Se4j
	pdBOhYcHyTtuI221tlpQS87hn5qYtcAohIh7Y3M1OgHWmJ0r9+gV8/py1rmAxsODshZxjJyLLDe
	iCjgf2BfniIq86qnO0RcRwy88T777AcO36jAmwP7Ll6SxJuB1TTrGm5xk5lXJwa9Mc9h4zCWnTJ
	zhXXUaFXkjxkdh5aItKhV0r/B4CgRXBn95gCqS3ybi4iInfUq1hkWuAvEv9VfZSbmC5pt2QTRTu
	jATa01tSj822HdUtNp2dMezfwNc2xeBqsPKHD7YjWExy6MQXzzWKh+ZmtfhEbMT31FPjMl12c7o
	pJEOAvQ4t7GeGVRdR+DmEiLOZXNDg/7ZCQQ4yHR0KNvJUMGCN6y+jFM0kLEXgaYUY5rWCHpyzqf
	wuzDu1HJ/Yly+20O3Joo7YiR9Bcfg2lgpil/Y+UCLkxrsJ7nZiy0VtMsW417hucUzJq4PkA8v+j
	KOUqPo+67Q5y/1jxJIJwObbgsF1q3takdk378t0YTXjAqP7Wl31OcZYiDC87L/VBVtiV8pneEMD
	wBBWdQclu4ccj5Tg=
X-Received: by 2002:a05:7301:1484:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38b278cb80amr10257008eec.19.1798074961914;
        Wed, 23 Dec 2026 17:16:01 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.134])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm46542996eec.18.2026.12.23.17.16.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 17:16:01 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] xfs: drain zoned writes before realtime flag changes
Date: Thu, 24 Dec 2026 09:15:57 +0800
Message-ID: <20261224011557.59398-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

xfs_fileattr_set() checks xfs_inode_has_filedata() to decide whether
the realtime flag can be changed.  Zoned buffered writes drop their
delalloc extents on submission and only record the real extent on
completion, so xfs_inode_has_filedata() can be false and userspace can
clear FS_XFLAG_REALTIME while the write is in flight.  The zoned ioend
then completes through xfs_end_ioend_write_zoned() on an inode that is
no longer realtime, or takes the non-zoned completion path and loses
the write and the open zone reference.

When clearing the realtime flag on a zoned inode with no filedata, wait
for in-flight direct I/O and already-submitted writeback while holding
the inode lock and MMAPLOCK.  Do not start new writeback from here, as
the VFS inode lock and MMAPLOCK are held and starting writeback could
deadlock with zoned GC trying to acquire those locks.  Empty files can
clear the flag once their in-flight I/O has completed.

Fixes: 058dd70c65ab ("xfs: implement buffered writes to zoned RT devices")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/xfs/xfs_ioctl.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36d..ff5a116 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -815,6 +815,25 @@ xfs_fileattr_set(
 	if (isreg)
 		xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
 
+	/*
+	 * Zoned writes drop their delalloc extents when submitted and only
+	 * record the real extent on completion, so xfs_inode_has_filedata()
+	 * can be false while zoned I/O is still in flight.  When clearing
+	 * the realtime flag, wait for in-flight direct I/O and already
+	 * submitted writeback to complete without starting new writeback
+	 * while holding the inode lock and MMAPLOCK.  Starting new zoned
+	 * writeback here could deadlock with zoned GC, which needs the same
+	 * locks to free zones.
+	 */
+	if (isreg && fa->fsx_valid && xfs_is_zoned_inode(ip) &&
+	    !(fa->fsx_xflags & FS_XFLAG_REALTIME) &&
+	    !xfs_inode_has_filedata(ip)) {
+		inode_dio_wait(VFS_I(ip));
+		error = filemap_fdatawait(VFS_I(ip)->i_mapping);
+		if (error)
+			goto error_unlock;
+	}
+
 	tp = xfs_ioctl_setattr_get_trans(ip, pdqp);
 	if (IS_ERR(tp)) {
 		error = PTR_ERR(tp);
-- 
2.50.1 (Apple Git-155)

