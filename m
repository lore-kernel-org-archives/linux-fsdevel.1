Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796012316;
	b=C/lb4HCPHZhmk2S4BEC/0UihvkzQlLkJhzEsXQan07MkXVNMAzB91a5+pUgWr6nEM+12
	 mTl49gU0ncxJPHgKNE9UuH5/9+DWdLziKNcF6xNEzozPybAE521GBjpf9VqU8tVbNGaPV
	 HqZ7kuK9XvXVoKbexo5GgGXjOSt8MXcW8VRExA17+EGOPQrFoG1BIYQcwPNQD326qKrLo
	 DqSPxc65i/I5XRYgS7qUJrN7ZlEbriNxRIFy0OExm2VCkYz8Cu2J0qDoEbSgHXuF355fx
	 BwscCjalVMZGAwqPy+sSstFYfrMguWuESfEU+aRtqrC/0KHIDNa1qJgNQ+cZUN5iiXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=486jormQRuFJVH/mwtC8Ln3TDZmtvTkn1ySUt/eVMpE=;
	b=WxO8N9lOqpm8JaftWw6utmi+h5S9oSTzBdQ2+O7VRC8CG37lheo92Q9Ikparsm4cdiCW
	 gbqYwNEI7sEAyTa1qbhur9soMj43y69SmadKoFmzWXCG8ZlSLOugloNfaNf/j5PDu38w4
	 5YDW1jb8N5AWVmg/JN3zlAwlxE55WMh08HrCEXxfJ61bzPUkH/PNe0DZ0Z/JGgRhprdsT
	 75MkufpecHBJ+w9IlbJ3KbXCq3PDnW9uOw1Hfrfe5b4puAI9wfEMWaCACdF2UfUe8Vbrz
	 tvl6bSBUFihuTxiZp79FThQMi50t5paPUCYj9yMZOOV1QILQdIpMFxikQPkaUmRL7HQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJjMSRGA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68BB6606A327
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 04:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68BB6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJjMSRGA
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bab10844b5so12476112a12.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 20:18:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796012315; cv=none;
        d=google.com; s=arc-20260327;
        b=MTtF47nbllEwPOnfBH71N1DjIu2/1tz2XiSOTS8Dp/za7F1DHulZnWO+t+P040gvmD
         vzVFjF4slDB8e1JrpXECRsJZL0WdMo1w4TJ9UGogH2YrZL3y3iB25dMtyoi0+p9tkYkZ
         w2nR/GnM2ajIN7M5lJR2taHjlgXLk0m5cT9zGmzulavqz7kSGphD5atJQWvzgL2BG44T
         VIUv9WXYwqAyHQs1YDj09j5j94VNCgyh+lB1oHSBVx4iekr81AQsPxjS/XfXIuAFKKFE
         x1GO07m+EbFbzf3bi1fxDPxfBJ0thkYI6Ik6UYQ1krQBHLUkjjjPx6iKSb9k+c6yrxUg
         kXkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=486jormQRuFJVH/mwtC8Ln3TDZmtvTkn1ySUt/eVMpE=;
        fh=tA0KaGbenwb1+m62kvz+JUmMdbMZ9hvGT1Ma2mmUjzI=;
        b=p2A9ttMqp1BXR9/oXAyJVJkelIjY7REumaO+Hxm56+BCbToBYQJlBzmHWpcUzdV35p
         q8Z1ELir0JK68rnhDqnhrZz7m3BXFoj29czQBFbP0FEmuc5adTY1ZAxA+Z4CC71yBc5X
         bJIMqscwGJGj5kVzP5lyzc5XIt85rZ3z+3Rh1PuHAalblhLzOStN9DbEXpkGStHTP2WB
         ws85U9XcP6g2hKz7DiOtyEi5RZx5Ox83IFCCdXyXmVhoe9EE0+7in+7Bk4AvtlapHskT
         FBWgVYoypLfKEGXw1eDOCOvuqZLGWLFLHHM1/uz/r+NgSGHMAP0Eflgtw28TavS89dxd
         I5hw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796012315; x=1796617115; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=486jormQRuFJVH/mwtC8Ln3TDZmtvTkn1ySUt/eVMpE=;
        b=HJjMSRGAchwlHoQ+9FWmYCyxA8nOCYQ0TEVngor7h2J40EIz9zMPFdVUlIeATAdWT1
         pXFMlZWdxLJ1pNKYfOmR7TeIfusXsJErWSiSXVZQOVajSg6MyhEbZoZyo1mYuQd4GCXE
         d32rHAwxMmX3PXpw0sA+YqK1TiCKyJFCZzzu0FdbuL+M80s6I9Atccq1A2EUVNop5hWs
         ffwSoI6Y0BqAykxwVg5HxmrxSZnVbV7gYZs+dNAfw3ppREjUKljqKrKdm4WERSzcLF6I
         EFlVpdZNTEKudil/7k6Eq7oj3jYFcqPqd/s1kEYFNGJPrWxlUarJeuJhY2HD2lphTgi5
         uBTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012315; x=1796617115;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=486jormQRuFJVH/mwtC8Ln3TDZmtvTkn1ySUt/eVMpE=;
        b=MeE7/YBtohjwp//fDQRL9bu1ubh024e/dcCajEWgYrqPWx7++upXWk+Rsp7bL+stoC
         vmLn/oyUl3kcqRT+7fEWlDMpIndNaPu+vs5vitqIF9c3FWJ8xitVcHghLiyEmWV1KAGg
         aHcy2XvIQB6l9qR6bXBn4OkVZnk++jSRrCWoGAt87J+03hAZP32/uVMahEpQDtE5ZDRo
         NDsWl3rArw3+Y2HdLAKPGEF13iHh1MGI7cv6UhNbFtw88nHucOdqsYQQPMhh3BhdZtE3
         DsaLhy6S2QxZOpVo+YISBEteOWsb5kENc4TYOYl/4rMUiihJJlT+hUyi7s8f7HAea07P
         dKWg==
X-Forwarded-Encrypted: i=1; AL+hErF8o3XdbzxHCSn0GfzRGSJXGIES+RtgMdlR9fOZtgFCYmId4vraKVmeXvAYMiISijCucK/rFtk1FSml0OHm@vger.kernel.org
X-Gm-Message-State: APuU4Z+t19sxSOXa+cn2AxkmpBBJ4WKZXjsqW13ET/O0F52qesX7V4KP
	2ur2xgQlscX7/7ob4EyQwW6qaoYZJfDluoVEJgHtvtG8jc2CUhPFUZqvYTMM/eAZhXQadB05fYG
	U0Jj2RwzZb9n2x2irZ4I3A/LGVoKvAg==
X-Gm-Gg: AZFdTZcLCXo+7nG37oPijpRIO9cJ9Es9ygEAISQ+uelfKnE14Sw5N3eWiqM6c5+2IaA
	S2FrJqCWM/EQrGZ9QWU3alLJxkyFkqZZZm1vvrVzZac3hr2z6Wzvu8jj0rCSMKgd+gr2YJ8Jbq9
	ZO2dpuGt/PdpeFjrmOkQZQcLZHp39FPDqSiDwTg1wI3OIL8gijbyo7PQ67Y4riXMecHtQyeXVvQ
	5KMW6xBSiH7G1gQregLABpK3lt4KI5tH+0KYn1VntStc+DxqEYxiAOBisdBbnnl8YXPkmy5bz2g
	Nvx6iR45ZJl8sA0IHCAyyzwzLzdhzJiliJAqOIM+z1HBTG+hCfuHWCwIQd/6herjW1BkrzNUQGy
	+Ra6sxcOl1ZxB/vWe1td4y17qL3qQRoRVQKlnRf0xAJZtFbFVGneWas6KEKnCy5kgPvN2QeClv1
	RJ6a7zAzQP3hvzprT+v5RAxcF9dqyHTDES9Z+SDb46Ndf+dgsRcuCWQFfzbdSXWSHn4PwS
X-Received: by 2002:a05:6402:c88e:20b0:6bb:20b8:3c4d with SMTP id
 4fb4d7f45d1cf-6bb20b842c4mr8674367a12.5.1796012314542; Sun, 29 Nov 2026
 20:18:34 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261125105614epcas5p4386cb5bb9966904c9ac38382eb6c753c@epcas5p4.samsung.com>
 <20261125105516.2160670-1-anuj20.g@samsung.com>
In-Reply-To: <20261125105516.2160670-1-anuj20.g@samsung.com>
From: Anuj gupta <anuj1072538@gmail.com>
Date: Mon, 30 Nov 2026 09:47:57 +0530
X-Gm-Features: Aa3M54r5nqdgBg54YVIfrF2TakjI8gV7VDikd5hYi2sGXDT3JlecKKyglnXmQBY
Message-ID: <CACzX3AvhUYZ_QbrCsP94HnZikSCZ0Tyh82WB_DZ+tnOSNLipzw@mail.gmail.com>
Subject: Re: [LSF/MM/BPF TOPIC] io_uring dmabuf storage I/O: next steps
To: lsf-pc@lists.linux-foundation.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
	linux-nvme@lists.infradead.org, io-uring@vger.kernel.org
Cc: anuj20.g@samsung.com, axboe@kernel.dk, joshi.k@samsung.com, mkp@kernel.org, 
	brauner@kernel.org, jack@suse.cz, viro@zeniv.linux.org.uk, hch@infradead.org, 
	nj.shetty@samsung.com, asml.silence@gmail.com, tushar.gohad@intel.com
Content-Type: text/plain; charset="UTF-8"

+Cc Tushar Gohad
