Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687660;
	b=Ck/OLe3nSKoREVicjanKkNrgdKL9oxog2tQTCWAWdHw+umqP9eFAG/cra4tU43aU0zlQ
	 2fnFIKZwonKZkEmgj0MWhdPHs2BG0sIqkN3+OCmHdyCF+MbxisE/NnBOSGMQWedg5XYDX
	 kh+cEGSFqutrA1QrXJE5GIFBPhlVjsh7iwFShCS7vtorVCsFSphqomGbCZ19/eDryqlGA
	 +wZff0H6dznMQBY9H1sAMeajYriDiH5U/pRs21WZltWfZNv4vgYMRzpAS/aJ2yDbVUprX
	 F48dle+ITOxP0LMBN326ye9iX3MnOZuOnBGP/RmIXiJMO9RaAaIZ5VFivM0Mu8KvNgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+h40/mCk5Zsd11qAHWvoh6KO9c0bcqjcGsVIx+eEuh8=;
	b=KCg9Ji18yBkB8bQESTznbrzKgGCTjcjbKVD3VOToXWjq13hCM4QyR1FGs+PGDFnwA0d9
	 y166kNE0qDJEnrVzz7xOQaLQ7WMzqqTfJBTfxdUg6rLATELJdbJexLb6yUrIbvUOELZlM
	 xfwp/DIXWwcZhl9UTb1YUDvlzxGCxlHYLFWbA+7q/RgNRyFdOZw3UxJxtg9eEHKB9k0N1
	 zWJbkmaPhMx363u/omBsvF0deKi9Mj1MUzO43u4/Pbc04h+Ms3tJsCCwpQYD77N98Amkc
	 ikjTTMBsJWfVgwfrqfV1tg1cmZ+ANDvjYwQ1FclbOrnR4DXaCv/xAugnBYdGEcEKgcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GheytoH1;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43937606A332
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 13:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43937606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GheytoH1
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f066274caeso16265075ad.2
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 05:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687660; x=1798292460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+h40/mCk5Zsd11qAHWvoh6KO9c0bcqjcGsVIx+eEuh8=;
        b=GheytoH1dkx4QhFlVkNiod1XPeuc+E/8vG07V51OIgzpE76jnEikvR0YS3osXs5ncL
         L6KI5X9cggIqT5wiAwlPuP/fGF5hgwkxbWAK8m/1I8YAcwoYpGWfzy9bv5a8vtFJlAVn
         CHZCjEOmcoDdZU+el10+iNQxFlSkL2DKnY4Qio74pzIkjG1OG/8UORK68ufJ7nJPKJjh
         g/K/XNmXzKoff0fQBO94LgcADMxNbgBJZ2hhMiZOUIgvuGVvP2l4fptLf0rbfQEWqxv7
         /OYpKrq9JNEbOmoVPpMDipR3v52enejn737NXi3T8HhiBvwAJ2PCO9f+EIfQjC7cvQiy
         /erw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687660; x=1798292460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+h40/mCk5Zsd11qAHWvoh6KO9c0bcqjcGsVIx+eEuh8=;
        b=N5/jnwtNNYOpM6Q0XZnv6ER2x3+nx/Dty223FkYyBV260v0Zg9NMTvRZmmBrOcVmgR
         qxKZ97hxcTNK9jcW5+HRceaHJ3TCo0FUS7I0CknJ6ke/MZIEEnh1YzZEMzlrPaevgj+M
         +ml40+UCPL1JuDqmsGJ8URLlOp4DD9vOL57ZD+nMF25SWfa9rm5ji+GTzHT1Km6OxUWI
         99nVA8JcCT5J9RHG0VWaJAQNrHwmC4QhvDCTvqkP+rDQojjQOUMMCYP8ixBi0b6XMVa3
         wzFgeyVzdPexB7s2dOhGAP7sTYVbSVcpLaJYAeBXJqTbYTDtFGg8GQx0z/n+it+6A9pe
         plPg==
X-Forwarded-Encrypted: i=1; AL+hErFUadc0bR9UVf+VCE+yaiIc3RZ9/S0XDIAuhnWzxIYfDSn4KPXRmA/ytB4rnk/42vRNO1rjXvKDVb2Z41uG@vger.kernel.org
X-Gm-Message-State: AB4q+uHs6DyE93N/6xLrBJVpmqt+t+mIflI7wAkquXQOi0oFF2t+gFIF
	USVP7qI6/G4MyFNK5wCATVuh1kvr7UQy7RbhcN0Ws1oSO0lmauC/7yyh
X-Gm-Gg: AZFdTZe1R89NdIakH6FQVm9etWNDInlt/3WWL/1ZwdcSl7wjiD2IkgljYlYBAxHzNue
	4sxpUru4E7BBuxbEiMi6/fNeTPF7wZ9Gdf6F740aJhls/Nu0y9PE5RAjEVXGQZEUnOpRvDfbmK4
	Oxlh6p66/LKMyPV7GHq0GtKkcYk27ju9D3wawAvLcJAsUAD/tvLQgIHlMuL8VcMAMxUctqxXTla
	J9g3AfgWqssdUxdsRE9bQ3EFBf6GGPFeiojit3MeeGGmZoY8J1zVT/h15P6fnCrFfqDUp1teZdX
	t4jabn74MsYoe0cqUkMq/+HI1TGCpjqC48VUxLRQcofQcKgbJQ9qvYr2L7I+nsyF7YwyvTsXOxT
	6d0FnA3p0eutXwbsYauv9covZU0JYt0sjyGoZISDo09Ez2PPuRLXzkwY9xSjsgQzOi/X+cvNjhX
	Gp8TTnGA4sgXm3ayWOC4msluVP7IsqEB+Hv1+5kB7yHTyLcFV4K76n3IvPQTBNywQyjZlAEYXjU
	XcyRKl7mi6b8SzWiFcVTN6nuHymi6VUBJB1/8AJw+R+Vg7Ns+wkH5Wuc5okOcayHx1Nt0kK2omt
	Ki5jNVK2wcPU1lhq0JUpwRQBuCm2ZXwarHSq1xYMObEJxdbPF4K/HXqkHCU8u2fPTuPwiy7PYcT
	B97B6Dg5gXYhiDzsfo34o
X-Received: by 2002:a17:903:1a6f:b0:2ed:eb27:6c5f with SMTP id d9443c01a7336-2f590db08d4mr14916065ad.45.1797687659521;
        Sat, 19 Dec 2026 05:40:59 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19de81sm11969845ad.5.2026.12.19.05.40.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:40:59 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Mike Marshall <hubcap@omnibond.com>
Cc: Martin Brandenburg <martin@omnibond.com>,
	devel@lists.orangefs.org,
	linux-fsdevel@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 2/5] orangefs: unlock and put folio on orangefs_write_begin() errors
Date: Sat, 19 Dec 2026 21:40:48 +0800
Message-ID: <20261219134051.3863686-3-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261219134051.3863686-1-zong.carry@gmail.com>
References: <20261219134051.3863686-1-zong.carry@gmail.com>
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

orangefs_write_begin() obtains a locked, referenced folio via
write_begin_get_folio(), but returns directly on all three error paths
(both orangefs_launder_folio() failure branches and kmalloc_obj(*wr)
returning NULL) without unlocking or putting the folio.

When a_ops->write_begin() returns a negative error,
generic_perform_write() breaks immediately and expects write_begin() to
have already released the folio lock and reference.  So an error from
orangefs_launder_folio() leaves the folio locked with an extra
reference, and the next read, write, truncate or fsync of that page
hangs in folio_wait_bit_common().

Unlock and put the folio on failure, and only assign *foliop once
orangefs_write_begin() succeeds.  This relies on
orangefs_launder_folio() returning 0 or a negative errno, which the
previous patch guarantees.

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1) with a mock
client-core that fails the launder write with -EIO: a second write to
the same page then hangs in folio_wait_bit_common().

Tested against the reproducer on v7.4-rc5+ (d14d00a5fea1).

An AI assistant was used to help draft this patch and changelog.

Fixes: 52e2d0a3804c ("orangefs: write range tracking")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/orangefs/inode.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/fs/orangefs/inode.c b/fs/orangefs/inode.c
index a3f50a0a2c85..d5776c1d4964 100644
--- a/fs/orangefs/inode.c
+++ b/fs/orangefs/inode.c
@@ -409,8 +409,6 @@ static int orangefs_write_begin(const struct kiocb *iocb,
 	if (IS_ERR(folio))
 		return PTR_ERR(folio);
 
-	*foliop = folio;
-
 	/*
 	 * generic_perform_write() can ask for more bytes than the folio it
 	 * gets back. orangefs_write_range describes only this folio.
@@ -426,7 +424,7 @@ static int orangefs_write_begin(const struct kiocb *iocb,
 		 */
 		ret = orangefs_launder_folio(folio);
 		if (ret)
-			return ret;
+			goto out_unlock;
 	}
 	if (folio_test_private(folio)) {
 		struct orangefs_write_range *wr;
@@ -444,15 +442,17 @@ static int orangefs_write_begin(const struct kiocb *iocb,
 			 */
 			ret = orangefs_launder_folio(folio);
 			if (ret)
-				return ret;
+				goto out_unlock;
 			if (folio_test_private(folio))
 				kfree(folio_detach_private(folio));
 		}
 	}
 
 	wr = kmalloc_obj(*wr);
-	if (!wr)
-		return -ENOMEM;
+	if (!wr) {
+		ret = -ENOMEM;
+		goto out_unlock;
+	}
 
 	wr->pos = pos;
 	wr->len = len;
@@ -460,7 +460,13 @@ static int orangefs_write_begin(const struct kiocb *iocb,
 	wr->gid = current_fsgid();
 	folio_attach_private(folio, wr);
 okay:
+	*foliop = folio;
 	return 0;
+
+out_unlock:
+	folio_unlock(folio);
+	folio_put(folio);
+	return ret;
 }
 
 static int orangefs_write_end(const struct kiocb *iocb,
-- 
2.49.0

