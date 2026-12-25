Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220827;
	b=Vn+Vu3oSiESBej0g0D6FjLjYaeTrBWKcCfXuimNm16AFDlYIKchLP4rYwLbocFs8Watt
	 062cpp0KIEZuseKXeK/UoSG1xW46yN6JWkYQFr97lx/PQ6jF1RYhpno5CWU92CcKMz5qj
	 giZpbzint+x0jPLsdLCWZ3wTT50mgkPo855moxgh7UzPBZSTuhv2fltuXdQyGLC+vqRQz
	 74aVivUJvZA9VEoYSgHGLD0jz1OUvzJ+M+C7vBXq7dLKaih7/n7n7Sd/73C990zjKnKXo
	 buB3BtbBdX3DGnv57NQoQHvHiJ6qCmuk4G0+0x1sPoBBvO+5r41IL8Dps6ptGfjMwsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WVaT+n3Enhezphg1XFHTD60tjOOyhEJAH41BnEP1wPc=;
	b=obQ1lAlmCKk3UbNTZhSIYVEbVlXL8+srVQm4JdpaDzquXM1SduDLQQyvZ+7HcnG/X5aJ
	 4NlK8SYNO+W0lBYEGURoLkEBQD8Uz3Ou3hNu3xB6ub54mEVRo9mx9yUiEiNxD1GDmFx+r
	 tRf8PYqKIUMUxA/uKBqLj1lSpoIPMi6eshwu2uJYb0gfPz4zQsB2VRkK18YgHRn08vnUg
	 1lkU1Zznv6Is4PwEB5aRnr2mIizjiA9pcpLq8+sCtdC1S28g4NmAToVWlWe9i931HyC/q
	 c0gkxqyp/AXnRzFlOtBzPVLluMV3Z1kQSORD5iwUGl57vSxHDLajJjmd6kfWQkRTZkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=bD0FOaes;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A36C2606A323
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 17:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A36C2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=bD0FOaes
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so213234f8f.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 09:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220825; x=1798825625; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WVaT+n3Enhezphg1XFHTD60tjOOyhEJAH41BnEP1wPc=;
        b=bD0FOaesi8UFJ78yUmWNxfGB7wQOBpIlMiKyc+hgYVjlpKqnNu+/zJyfp0TW2kXC21
         RqFoJ4KUz9QvSaDdTE9LRVlTcQ8QJB/VNe2putInt6LDRPcqaruDZmeDHRdxAa7VMeN2
         UhhDnFpYpgXSYfOZV3uaSgGQaljW66nKFsdTYXdUwLJKxzGiITSPC+LI8SNKMsbQm8hY
         icaH/K3K5mletKGkEyIyYjE4r2Vk1Gp7jdyzOeyEyzV3ODGPONJNrF/xEv90ihYZY7Ur
         STinRr3SgVAwHd3/aSa8jn4pQ9sdp9L0CvjvHwjRkwRV+nGmhhY+owUYuNrexFw0MkWK
         fSbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220825; x=1798825625;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WVaT+n3Enhezphg1XFHTD60tjOOyhEJAH41BnEP1wPc=;
        b=ZsLZPQnvbb5qJtUfBqEcilAe+TfgDhovuueiQSf+mZRjKfs8kFb9NhdsaBNi1DKvhN
         HsBGqsxwIZeZs2pD6aO/T7iqpFUZKZ9e30GBIQx0JM1MBlyZar+SR89+eOpARD1GVQXJ
         eQ+XkHoNfIccpW+nYr19QuHOYTSgqQTrzBPgUz67LqNWEtwqYoEcRWf+r38iTJ/9aeok
         U2Sa/vwQqjJ4hClm8lClZrcjfI0piHvw0Tefe+JH0zOy+R0DPtcr7CRXjfVR7kNTXfRi
         ZU7hbMs7Afq98jkNTuGLE7tbelweYi9cEFQc31lDjA/0I4iAFi/yMeC91A71xBU3v42h
         +udA==
X-Forwarded-Encrypted: i=1; AL+hErELEv00XTvWUpgHardVFHXTwtFDiEOAuPiq8ppZvjlKnKNTgVtdxYgGHywUGHObcI1ZSFFjeN18TFPhoLxu@vger.kernel.org
X-Gm-Message-State: AB4q+uFXIQStqxcnbCbmuKIeB/FRoebTa4cgb/NEzZ+tfhd1KR14Y+pe
	EeasFmX4T+FWyJztME+351tqBAaP278Dmis9YiAKuOaVU1LOUh30/TuTjVT838GfThY=
X-Gm-Gg: AZFdTZdfQehPdWWE7Tj9GQpFNEPakf5FgusjWx+U2t101DimJA6GiyDolWC4fZMtBbI
	IqolTLNTAnM4Gtg7Ot56q/VvF7iopqhWarL96cC4gziPgue6BRcOajMmDt8GEGoSdt6lhV8HyY8
	CGn5TCU6Z6ufCvStr/EghTybwAqr3YrfFWYwOkbljkvuXqXH9ApeOGQsoGY6TfvRgKSRnyCrxq9
	v4mVIH9JWRlI4j1Uy2WmxqL+8Zpg7yDbySAOZOf7gyc+5YrBpoI3xzMuTHhXucvN/n4hbIsudv2
	eq3qkD/Zy3Ottt1IFsLUGY9cXbK9Xx+Udy706Nhj2MQHaZCVxMsEQYtNUVdDQLR1fh3+3iBnKNw
	yfqvYvv7xy5um+hfoe0VMnXKOothGp8RWF7bPJGZQweJybxI8P0B0ImDjDX3BxBIo6IKToE9y3F
	bgpQ5wC8yOjmvHZN8TFgCu5D04I+e56W3kkWCDRDash/9pfE9cdq0RgUjNnypbhtyh+xuW7mVoU
	Kkzq5HABYxKB7DeCLY8iwREjHmH+oTRiU90DU70attDWCydpPVV0cxyrpczUz1SpjJYgcPlOdF9
	YFIDgkoyU3EgVi5iGahwaBGEgPos3JKY1mhh8Gd17xXXc0Mo/7VPi0j1mUHL7SGm4U/moIB4cHN
	WZJJO4woFpRngsZihf6bXKA==
X-Received: by 2002:a05:6000:1845:b0:4f1:4df7:5270 with SMTP id ffacd0b85a97d-4f14df752f4mr10553249f8f.32.1798220825206;
        Fri, 25 Dec 2026 09:47:05 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm18825495f8f.0.2026.12.25.09.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:04 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:03 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
Subject: [RFC PATCH 4/9] dm-linear: report holes of the underlying device
Message-ID: <c5d4a79cd0378ced3ac7d9766a6936f1f3519c61.1798220518.git.lars.ellenberg@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

A linear target over a loop device, a thin device or another dm device
reports all of its range as data.

Implement ->seek_hole_data() with dm_bdev_seek_hole_data() on the
underlying device, with the target's start offset applied. If the
underlying device does not support the query, the target is all data.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/md/dm-linear.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-linear.c b/drivers/md/dm-linear.c
index 38c17846deb0..3dbd173a40f1 100644
--- a/drivers/md/dm-linear.c
+++ b/drivers/md/dm-linear.c
@@ -150,6 +150,19 @@ static int linear_report_zones(struct dm_target *ti,
 #define linear_report_zones NULL
 #endif
 
+static loff_t linear_seek_hole_data(struct dm_target *ti, loff_t offset,
+				    int whence)
+{
+	struct linear_c *lc = ti->private;
+	loff_t start = (loff_t)lc->start << SECTOR_SHIFT;
+	loff_t ret;
+
+	ret = dm_bdev_seek_hole_data(lc->dev->bdev, start + offset, whence);
+	if (ret < 0 || ret == LLONG_MAX)
+		return ret;
+	return ret - start;
+}
+
 static int linear_iterate_devices(struct dm_target *ti,
 				  iterate_devices_callout_fn fn, void *data)
 {
@@ -201,11 +214,12 @@ static size_t linear_dax_recovery_write(struct dm_target *ti, pgoff_t pgoff,
 
 static struct target_type linear_target = {
 	.name   = "linear",
-	.version = {1, 5, 0},
+	.version = {1, 6, 0},
 	.features = DM_TARGET_PASSES_INTEGRITY | DM_TARGET_NOWAIT |
 		    DM_TARGET_ZONED_HM | DM_TARGET_PASSES_CRYPTO |
 		    DM_TARGET_ATOMIC_WRITES,
 	.report_zones = linear_report_zones,
+	.seek_hole_data = linear_seek_hole_data,
 	.module = THIS_MODULE,
 	.ctr    = linear_ctr,
 	.dtr    = linear_dtr,
-- 
2.53.0

