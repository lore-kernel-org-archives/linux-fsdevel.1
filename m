Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272308;
	b=R1a+ru3+zLIGbWe/YVCjArbAdJb7b72X0QluPBqZOSw+YgaO957X5l4BEVxQdmXo9dPj
	 5hzAljwcZ/6tkoUcd/vCK0RzSFa6JRTNKw80bzpdHD+IRO3wd8QVgHRcpOrH52Kwwc5Rw
	 k1eqfxlD2VjG220rckvRo0xVOTPvyC1kDUiyUs5K8I5b75OkdsDP2r2Nuyn8bN8PpWx8Y
	 3OIETzKbzs9gXS0QM46haemFQORiMsH1Se6xK91MSzfaGnRTdrmiKEeMFix6ftgthkAsh
	 NuLRDc9mwXDZeqvk0bCGtwQ3AXRza94CBFXmZMDt1uiRQaxwVKdSduqpQYbx3xqzRZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
	b=IondXbGPfFZncDg2MfmGVaMmMmz5Y39uUfvk40D8Ce+onBBXFznZlzISFeikMqB+AEVI
	 KAoUNWlVbvAatruudt0mG3sAkJjOM8lqheRFTeDhhclpYhKh3stqcEaeeIlMf3ML7nkvx
	 v/dsACkHtxQpDeMpsiXBee4IOSv/N/2JFE5rgcGXi7cEOfhwOXuMRRRc3ze0UbJrW+a8K
	 /+fDDADxZK1lC+i1wEsv1T80l4K1YdBYSatJaqELq9EwE8OLOfIz5EFnW2Tl7WIyjoO+s
	 2CITBJ5rdbTaqq2eYyspeuYO8Xb8ruYZQsxJ7QmOA5AkvI4OBRVlm2UIW0kZ8ldRLCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I8YZabhi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE5E5606A31D
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 18:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE5E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I8YZabhi
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-54492d8a988so58171cf.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 10:18:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272307; cv=none;
        d=google.com; s=arc-20260327;
        b=L04TILEqgvZZKgkaotDdhtDQ65mWTung38J3mTtKyric689lwV3HCc0M7+AOT3QG2F
         Y5VcVA222qyfR73Ap7kTOkIfMWme+QYbF1HYVSdgsIO+9vSCgAbmuc1JP2A/qlNGifgp
         6o7t/ZHsEOhGI+pRL6KI80pOL2GD5yukxlvDvfoT+Vb5eu/ujMuSS0fpW/ub0/q7D+EV
         ZSYgcEFyD6ZMHyKWHPHvuo+DiCunS1jNIGtajxtp6tsDuy+kbGmwFAvyWqamliACjkAk
         slo8OvQeytY4xkhjR8KcnYaBAo1FyCzj9FS4SJ+2alNekRNsrIT5/GxvP69EGf1KA5yD
         qgrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        fh=q1Rr7hRFTJ8435qKc/3hWtaSm0OIvszSVoMJo7RrHFM=;
        b=BR6CgorbHK+nr5AZ1Guq29LB36lUyPEsoV4jAVfk5pcDCbwjj2RmAcWGpbaxBcfE7e
         dRqS1ZEJh4+SGr4i2xMeN2HPx2pkEzzxIw26Br773al42dTiLwhduxvPrEZdUnNo7UUx
         SDiHa9ixsjBnMjxOJyS0HUuB56iTVUMreHPCtryosMkkL24deh0ndrlsl32OobiUdmX6
         luNUo4GeLltxyyBN7Zl4npRE2HqBGXm6Q1BIib5mRxSyPkPjubV50zNmTRklFM/iwMmM
         pJAKusNIN6v+y7gb6D0iGjpOePQWZpa7RgqSBDf6L8cpRWi9+anAhr+CEbrOhzFs36n3
         5NTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272307; x=1797877107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        b=I8YZabhiTAu4ZL93CTpox+/p7SoWhjbi7WXVSHYOCS1dqldlrDcp9ucDae3uXk+vP6
         7oiPRJIGHmCiG+8NBaX9OkPjf9bMdh3RL3lq/JeDV1X4IYv3tUnbSpSt4uuaVwSI9XIX
         z0kbgkP9gcf3TjJpGFWXPoWlF4yPy4/gS6SzwZmOBX1vVZv7wiVokIaGKEAxQ6q184A0
         6tFXS1dlIXTz7MBt/ZOBMsp0Z46wREqrPhwu+HfdxeeC4Wks1gGPo7rCevdwVMMEWt5A
         XO1HYyF+4xG/2+U2kdEhAGhC4W/E72sND03RKRgztvE1P8L/mbkO7deAS+OvHkHdvocH
         ct6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272307; x=1797877107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        b=xoLRhQGi9SDhp1Cf/0QJzJwG2qMukg1yptDikYYJ7Cj5Qo2Lt5OP0v7LjEQG+kG+kY
         txcGVQpbkRkLKCxnzeaB6f1qjqraDHUQYnCmXs9wM/C9PTELn5CiVYDKnuk9EXlqjayx
         7+aQ6FKnYmYCtANWzU3MBcqLa6dQaCsyTkStZv1rW0xKHDQz1+LFd98GDhawl5uNoeSb
         O3lQcF3ff9k2aWN8b5n9ymc+ozzBawlw+OB7BlFA7I9DADiaYGSgbJ92Drm2pvpiTN8X
         VETzgJ3fOKVGjBB9rHv8BO4UGjmD8MGJrNhHOeNS9C5J2/bhDKBlY/HlEOZOaINi5rtc
         c/RA==
X-Forwarded-Encrypted: i=1; AL+hErFfZ7DZ+sEpDBIrehF+6asbmN1N9v3OY70UlQJMO84XIsuRVkX090RkOs59FhQRs5yJlLMjYB5MRKftqIsT@vger.kernel.org
X-Gm-Message-State: APuU4Z/Mij0RJMJhdqYDeDYnWYlnJ/dyqrY9xjdFchouXSh1hn8QJ69P
	qBCzwdUHg50n50hEiAcJoV1WIJx13u7h3k4w1PYjjtZJ3el09JuG7e5ETuwnoAqz/2BqrMRJtwE
	+Qy+1hJvYLWWbaK9uLYtpgiLKWqAxD5CK2WjvOO6F
X-Gm-Gg: AZFdTZdLkiJ62wWcB+rM4tpDgQj1E9pHDnK7nF0SjlBxE0WeTsCI8fqidyIoLlYrXC5
	xaXP3BG5oKOC68nIgUxaxJqG5dd2ZNTK4zgKzls0I2qxX21s2/pEZvIgQVnURlllOcIok+rvUxn
	rxXxObQq6K6so0t05agyV49Zjs+iLz4Oeexf6zZCo0Ck/6sbIX/teOK/ydR1k6nEKghAUtkx+qr
	pNb6F8NkQtbw1TodBG2wsfmfwxCfhBv4FvkSZMz8s6LqxqmehtL+KXClz57VB6pCVh6/OMvfddP
	ihQMK0Amqrn9EoxqV4m79inhdi/rAAIdOLMmV012qzZwkW6ZdiFqlh2eQP1r+EzrGJMRp+Q/1ur
	GQZCO+WSFIpbDnIHUpPBantL/9WFKXJlUc4xtgC4Hbo83IZCATY1gldixFBaw2l1spHqPPSHiwu
	5jI9cjXlnrEwRqJUUhlHT84GWWUw/jKWLmBRxRHZ/etAnizpQ=
X-Received: by 2002:a05:622a:2516:b0:534:313:9b4e with SMTP id
 d75a77b69052e-5602f37f410mr121191cf.5.1797272306312; Mon, 14 Dec 2026
 10:18:26 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-4-souravpanda@google.com> <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
 <CANruzcTZZhrkmczVD_gEG89odJ7ahBBOZEr_nsd+R+2vyvPJLA@mail.gmail.com> <20261214-punkrock-befruchten-wahlgang-bd0d71b822a2@brauner>
In-Reply-To: <20261214-punkrock-befruchten-wahlgang-bd0d71b822a2@brauner>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 14 Dec 2026 10:18:15 -0800
X-Gm-Features: Aa3M54qU0SJax-iiARVMTNrJ95TjJzyWW9RUB9VjDdMaG4o3iqsgPsjUC90ay74
Message-ID: <CANruzcRKnGVyHQ+A_hKrvOSstpTALKveT0Z+-_R7=pLREQAyTA@mail.gmail.com>
Subject: Re: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, djbw@kernel.org, vishal.l.verma@intel.com, 
	dave.jiang@intel.com, alison.schofield@intel.com, 
	pankaj.gupta.linux@gmail.com, mst@redhat.com, jasowangio@gmail.com, 
	eperezma@redhat.com, viro@zeniv.linux.org.uk, iweiny@kernel.org, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 3:38=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Mon, Nov 30, 2026 at 10:08:28AM -0800, Sourav Panda wrote:
> > I was trying to keep the errno unchanged for existing character
> > devices, but being consistent with block devices makes more sense.
>
> I'd keep what you had. I'd rather not change the error for all other
> character devices. EOPNOTSUPP might cause userspace to "emulate it" and
> that makes no sense for e.g., a tty.

Gotcha! I just posted v1 yesterday; it diverges from your comment
here, so I will fix that in v2.

https://lore.kernel.org/linux-mm/20261214030448.2826328-6-souravpanda@googl=
e.com/
