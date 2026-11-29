Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964820;
	b=B4LZUpSVopgRQIMfYTUQADnmAWgtlze5C9s2VVdoeLuMctPbT+M7TN8wH/PnF72V1aTF
	 26sNUp0MgKq4WVOGt78r53JjZVT3uutWdR2/n1mc72Frj1lfB/RrEruNybzf2uguqumIr
	 ZR+rik1e8E+H1XtqcfLFNcffkihyg4cyyBZSz3Wpsqls/7KuuqNC9e718SruSWAZu50a8
	 7V2zDuK2b6ZG1E/Bx9Ww4ctnMO3at71hAoyvOoFbNHIu+pYX7piwf3iTPNMMlK1+QdoWY
	 R382fmBbnrxdac36Y9UbfPmsN7uWfWholaGUuFXF2XGECIEO5GQOLVchA23Gxf1Bmbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=uZd13IGUb6VYblkQkxbBGkYYHKT2sAu63UpUy4G4esg=;
	b=MOs24PPqvc4qZK1uyRuRHzEGUjIVTXZ2hPF7QOBCFk2ItSX6Si3/oHOdWwOkaKU3EQW9
	 RxnCpGGkjzLdIMoRC85eTd1DZztBmZnjeDRRTBIfiSefmv4z1JPmyU0Ng6+hV3LQcs0iz
	 WYFKLVC/5mp4oSqJzwOTAg645tS5NUEGex9I9AqjXfofir8GwnPnN5eR0zbg5hEPXgfYH
	 zLxSpkP21bpanI9IwJdJm33lelJemQ2QQWiLmgBVAuA5tIW4PdEW+dlTd8EQRp24wPaMj
	 /TsL6Yezv1aYMS3E4lnr07pAbNhKuqqRi/pcRzbZ9oFTxJULl4BTF8SW+GbRB6MyuFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wn0oWzxb;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C16F5606A32D
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 15:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C16F5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wn0oWzxb
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b3402105b9so66149617b3.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 07:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795964819; x=1796569619; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uZd13IGUb6VYblkQkxbBGkYYHKT2sAu63UpUy4G4esg=;
        b=wn0oWzxb39y8DwcxohUkmZ+RkF6XtPJKZ+FKhDozN7up0SSo5F5rBoKR+IqOcn/BV4
         AQKgFiXs3TVzwFYgTO8Awph1YpPLc2QB/fdG/QQGMuwBxoISEEDwQrmrpZFekxC1z6N5
         kFCCR/tzoEJzJ7uip8l6goEF5kHoErxTLn+/0iUv6N48feEFhWXQaYEA/lZGfqFnkKgZ
         wv6RBRcqxjJBzjMOF0ZXly9CQWA80JaEV+jFbqhsyYc3g2WSk26cEp+0/vd9JWAzWJc7
         9buybM3xyG/g32ls0wzb4wXll1rek9cKy49xccxFVBviYRLihuBJITvla2edOMED3Zfh
         8qXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795964819; x=1796569619;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uZd13IGUb6VYblkQkxbBGkYYHKT2sAu63UpUy4G4esg=;
        b=ORXcO1hdYCiY12Ha4DyaZIhpIhcTJDEXrPW3MyNks9tK2o/A5TJm5RpzdD1wRqFO/A
         4zO081Xz+Zl1DTkqLWfziBNbnVUHz3NCvZC0h7RwEcqFA7zxwDPBQICyCUdlMww+Xpwl
         6e0LmqeDUocb4tOH2FZto+v+ZInSBFAOIPxfhXXcRqhIQ7rxyoy+KjZghKvjkzOoSvfA
         BKmBurphrKtk9nmP7wByM5cVi1YMbxzo/So2dKz5vJwdZk2gVTUoAP+2BRsGhQtBzVEe
         GURG6MBKghJwZeBO3u3X2onJwCKqkj4hfbckcDolIn3VCGTlsl/5CxtDnqsp/JDQ5y4X
         0aUw==
X-Gm-Message-State: APuU4Z/JlAMzGD171LO8lrTeLXlQIvHrxni7wtP/9Aftun/iSU2fvNTs
	NfCua32VwA2FBX0ZnmJNzhKrY9XjC92ArJiqlrM/rPIX/Wt2rToo1FBn
X-Gm-Gg: AZFdTZdGRkhi4sj3s8sLy3RBdSLMCrVkWwvU8iyg7iN5UIxo1SZmFj0qBSL8DTf2o9q
	nZr6O/AFGUWgS15Kyz0tCi6AStwR2l5lHvoz2dCxzOySkig5ThNfDqlKbH8RMgIXwkviL4WM3UG
	Q/TYT5gKnaU2xe7gB44UZM7S/9oYjJQd7Q7kEInbCBYNtUX99utWb/3JvF/mmne+9eWKmNEtTHn
	ZLb9+pj1HNpgqTf09ExdPTv3dGMcDWdN4Pp7+vBeHOI4hJ5ZfiNV82iESxXiDxepUbLgufYJ2rk
	n5/gjZ8WAg49sHhgjvpLQWPr0dZWt+7ZsLpXROx2d8SBoUsUh6KbU6MIsoAe13mQFTQh8kzB8iC
	/stPgQzXrQJCR7i0VQaZ1KmSL0mljaiq3WQzcRE0vU3TTKgN2T3rJcmS19TiflpgOqQKjvY4yly
	wlnsV3xtd+v806shMnuiQOXyHag9lTgwe69joJXbgXbLdZybOg4c1NDYn7NlZR1gzoUC+4dnH1X
	j8KHsf2qZy1TDGcD2PWjH7kA0xf44n2D119RSO4et2GfaS5QPClkwL2rG5J3fJO9pSkdegxmY7+
	6ooPawxocskqgws=
X-Received: by 2002:a05:690c:650c:b0:8b5:341:a109 with SMTP id 00721157ae682-8b52049cda8mr115418917b3.52.1795964818690;
        Sun, 29 Nov 2026 07:06:58 -0800 (PST)
Received: from [192.168.56.1] (104.244.89.145.16clouds.com. [104.244.89.145])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm270930086d6.37.2026.11.29.07.06.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:06:58 -0800 (PST)
Message-ID: <6b0c3f92.edd7c018.6fd88.e89b@mx.google.com>
Date: Sun, 29 Nov 2026 07:06:58 -0800 (PST)
From: zhengzongmin <zhengzongmin8@gmail.com>
To: shaggy@kernel.org, jfs-discussion@lists.sourceforge.net
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH] jfs: skip BTROOT tlocks when releasing metapage pins in txAbort
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

From: zhengzongmin <zhengzongmin8@gmail.com>
Date: Sun, 29 Nov 2026 23:03:24 +0800
Subject: [PATCH] jfs: skip BTROOT tlocks when releasing metapage pins in
 txAbort

syzbot reported a slab-use-after-free read in txUnlock() on an aborted
transaction (extid 706dff62c3dd6a366ff9).

diWrite() rebinds an inode's inline B+tree root locks (xtlid/blid,
marked tlckBTROOT) to the on-disk inode-extent metapage without taking a
metapage_nohomeok() pin. txUnlock() correctly skips such locks with a
tlckBTROOT check, but txAbort() does not: on abort it calls
LogSyncRelease(mp) for every COMMIT_PAGE metapage with mp->lsn set,
over-decrementing mp->nohomeok to zero. That lets writeback free the
metapage before an earlier lazy transaction reaches txUnlock(), which
then reads freed memory.

Skip tlckBTROOT tlocks in txAbort(), matching txUnlock().

Reported-by: syzbot+706dff62c3dd6a366ff9@syzkaller.appspotmail.com
Signed-off-by: zhengzongmin <zhengzongmin8@gmail.com>
---
 fs/jfs/jfs_txnmgr.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/jfs/jfs_txnmgr.c b/fs/jfs/jfs_txnmgr.c
index 083dbbb..a5f1ed3 100644
--- a/fs/jfs/jfs_txnmgr.c
+++ b/fs/jfs/jfs_txnmgr.c
@@ -2618,8 +2618,15 @@ void txAbort(tid_t tid, int dirty)
 			 * transaction(s) but has not been paged, i.e.,
 			 * it may be on logsync list even though it has not
 			 * been logged for the current tx.)
+			 *
+			 * A tlckBTROOT tlock only rebinds an inode's inline
+			 * B+tree root to the dinode metapage in diWrite() and
+			 * never took a metapage_nohomeok() pin, so releasing it
+			 * here would drop a reference we never acquired. Match
+			 * txUnlock() and skip these locks.
 			 */
-			if (mp->xflag & COMMIT_PAGE && mp->lsn)
+			if (!(tlck->type & tlckBTROOT) &&
+			    (mp->xflag & COMMIT_PAGE) && mp->lsn)
 				LogSyncRelease(mp);
 		}
 		/* insert tlock at head of freelist */
-- 
2.55.0.windows.3
