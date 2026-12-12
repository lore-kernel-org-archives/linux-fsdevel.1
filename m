Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098799;
	b=bZjJTAorbkdkWvL9re+/Ta4/X9NorcWO/YGKuT6nTNKdi3u3wLMqR2LlndgL2CmBn1Ie
	 6RZYdU22iXbYIZTJkrNxtpGHFl3cZIDQGNChIaorDh818PsdUIBDfz612/MKHHQ+PgiDl
	 mJNWV3NKUYKmb2VeJcLZoR8YA06qf8hA8hJaNY4hJeQUFpYdoCuWU05jI5ycwL4+22BDu
	 YTreJ2TIwnwDroOu3Fh0Rt+7q+d1pe42Xf5V5RDxWwd906oJX3WhNrxeCuBpnZi4UdH+j
	 dJ6o44pZmNvtW7KOJ8BQvfa5OkdvxNI7g4NYgfJ8X1703nT03hPGcQRyKnwUUCB5vIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=i2eBa82A7LrAvNsFeBQSeFGRFRLF9ivKrSwzJBQ/9R0=;
	b=Ux0SC67KPaFouXR4tUphChC9dOliW18Iz60fDLaZ8P1WzupJDmxdhCpRqIa/Syf5ACMz
	 SN2hKNxLbh0fZw4xStSf9nTPYHOYHNWs01XH/YJOyiEBuXRaWgUjiuL+3+dp46hNBfzZj
	 ffduPD8In3nWcDJcjbLWMw4ghk6K7nM6UEXCjf+lfcr3Sp6Gn/QqERpW1wUjvl7sfQHNY
	 uD9ZMET/dGSG3VButafLot6aN9lk3cKpyRSRfv/J140aD9fiZqamE7DxVpjY/dFuRvtTI
	 qgoVs9J9lZeMWK7qwTFzX6cO3G3RP8G86W2mvAZS9JBE3uG+W2CvFH90kyAFURsJiKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mzl5Yfqd;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54253606A31A
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 18:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54253606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mzl5Yfqd
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so19215925e9.3
        for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 10:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797098798; x=1797703598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i2eBa82A7LrAvNsFeBQSeFGRFRLF9ivKrSwzJBQ/9R0=;
        b=Mzl5YfqdOvWDBL2ltdWcp7sCM5bVjY2zOU44r1YG3u5PVoVLI6iXuZOa6vJxHpYk81
         +x+HYZdwSA5CcFd6YOYi+xoCPDh9JkQSDgU3mVDb6RpNq1oNgBV+UMMf7fKFxaGxR7Qi
         hSMk4H2mT17NaMZcD8o3QqgiOe5/E/AbpSI3C0qrRvS7SO5xwLqK7LCd2Pi+rigbjqf7
         0szxY/JSwA4chll3gB916J91BIr09A51hNFRsq6JpEkeg73PPZQLLd+/d/xC5x/lSEtA
         TnR1PJLWh7pjQiFQ4lhcgIfj80iOsH7XOsBgHXZ2HhxIegPPW9Pe9LDJC5kYLxVBnxtJ
         81TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098798; x=1797703598;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2eBa82A7LrAvNsFeBQSeFGRFRLF9ivKrSwzJBQ/9R0=;
        b=XIDiIPAM0L8EGVxQwYF/1qiERjX19y+IWcwiv2H2EQD+jbd+jsqhlbNJltILB+dG27
         ahj5nCulWVYHI5B61HZWPS2y4P8Fub1GD9Y2zTO/LqxjbTQMGeMHxfsKDzjN5a2OeooM
         zTc4FPb6i+HqZnrXhjabLcjy7HJDguBhBfXEIE5474zwgQDAyijlGFhsg34nSP+8S7E5
         8vBp6sVG23x6ntH1wpsOyfOj2toKyx1+eMh2JW7amjf6/+zo6C6eaEiiTfPIxqBVOEXy
         bRwSOBrPR24LikWgod5nnYxP1eYJOHM4ngjeb7VA3gAHt45aFQuj1tsWe1FpwJUSRz7R
         vRgg==
X-Forwarded-Encrypted: i=1; AL+hErGnFxAMGdobHi3HpUPKWgwW3nfHqux8p4jJlD6ux5+CGsVF7vFLcG6DMXpN6tjft29qDex0sEVO+46N1HP3@vger.kernel.org
X-Gm-Message-State: APuU4Z+CkaYr52gXiDMfvtFp+Nh6dUJdOGNY3AgfXxmqIWpSL93ZCNLu
	TbXxGEMCgN8bEuSU3hgz4nHAFx3SUEVVi9O3cEmnticH8g8qFuESGo4z
X-Gm-Gg: AZFdTZeu3GpU/g5UHTl7vepxmT2v8jY4EyzY9WyGBI+TYX0Em/Sg2jku2DpmG+8F0Ta
	eq6W1NKACh/qfPQn+VWIX2eq0CmpxWBKVyM2dzsUdS12R+DHF2hSEmvUWpYMpMgcTVU90eNnR9k
	YpJUY/9kNyEWifoJoXKBiqhyP/GdloSj+Bg3riy/GCxg6ecXb6pGYP+U/3dTmyrjRoXAmqeWyBm
	UbYp5hLT8y9EYAhFDpXetnYRM0AvhAXH956sXZskuzMXREk7Xj7NK23Jy7+bKO04pVTqNfJy1t7
	zQ38pN43reItom8yPWbGotVHpetbC2/109VJGZhnAQueB///+QB9BrOOhBCm65mD13nzVk3CSsU
	yN4Z1LhaqYuNeKzExZllXtl1JFehX8vdS/3OFjPTOpewlp43VlcFzG5B+1bPIlUX4CtezWo6VHl
	X1AK0JKBX7jYQtu8gFwNFtzAU2c3fGkkjxEkBbGuD5EVyDc+mt+I3s1QP4HMeraIV2sfUG9s2bS
	2eEaxCCcO1NcfK14RcNnLvJ5DkIjVj5pxoS+3jLvARrkDfyfFgs4L/bVY+EvOeUExzR4lKpisn6
	VuGNhGmp7kGlNzBxp3RIVvxLTvzWAwe/JcJQMlsc3NumlpSLtMbfOtDhEqiQwlNZ/Q==
X-Received: by 2002:a05:600c:1d29:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bc3686d34emr38805095e9.6.1797098797558;
        Sat, 12 Dec 2026 10:06:37 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342fc23f8sm15225474f8f.51.2026.12.12.10.06.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:06:37 -0800 (PST)
Date: Sat, 12 Dec 2026 18:06:36 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Oleg Nesterov <oleg@redhat.com>
Cc: David Carlier <devnexen@gmail.com>, Christian Brauner
 <brauner@kernel.org>, Shuah Khan <shuah@kernel.org>, Josh Triplett
 <josh@joshtriplett.org>, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [RFC PATCH 1/2] pidfd: add PIDFD_GETFD_NO_SELF to pidfd_getfd()
Message-ID: <20261212180636.3074997d@pumpkin>
In-Reply-To: <ax1lx9ZxCvE1bRCo@redhat.com>
References: <20261129212732.805592-1-devnexen@gmail.com>
	<20261129212732.805592-2-devnexen@gmail.com>
	<ax1lx9ZxCvE1bRCo@redhat.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 12 Dec 2026 16:18:31 +0100
Oleg Nesterov <oleg@redhat.com> wrote:

> On 11/29, David Carlier wrote:
> >
> > +static bool pidfd_shares_files(struct task_struct *task)
> > +{
> > +	bool same;
> > +
> > +	task_lock(task);
> > +	same = task->files == current->files;
> > +	task_unlock(task);
> > +	return same;
> > +}  
> 
> Do we really need task_lock() ? I guess
> 
> 	return data_race(task->files) == current->files;
> 
> can work just fine.

Someone (or some bot) might decide you need READ_ONCE() (twice) to
stop the compiler tearing the reads - which it never does.

David

> 
> Oleg.
> 
> 

