Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028040;
	b=O026oM7v5+Ckle1WyBHWfSBFyrb5hTtRt+7/i7LLV+JEwwen8Il0SNyU2oARU0bFs8gM
	 pWRFdLOP1/aLU8fR+WCMZRrWHjvZq5YQ4XYAIKTJK1okzAvw2u2qxYxF3c2NKvz6Ycg+q
	 2HbD1IdKUa4gkmU/wiWRTgfBQ6GQuJtezGuWCReNel0Y+gisJOZtoKZdFT3+JS+dEe0kl
	 ir6QJEA5gbctDjEhEtQ3DQGAzg+hHJ9OWQbRqh7xl3Opp5Yds0aMQGbd12g1IlqsKGb/l
	 yfWrKTOAPzxIbmiYveeht8g3VhCWJaHp84cslrdoLTD2K4cJ2jOjWrz0mXivhlzEm9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=cRUnM+bZ/4jH/icWE29Cq822DIRs/EaKcb1hhqVEsvw=;
	b=YfmOyzQEU3zoFAVTG96obKJMYUhFBKkYf0zeWda25/PMxIlWnJCATcBakSIyo852/+uy
	 f3fpkTNKMo9IfyQ02JS1OjDKUwfFRLUhf4+5jAcDqbUA75CvJz5IXYUHAeY64qugxM3AA
	 AXwcJO8s0ZBwo2Da8F6omQpM8WM64uN/uaCg3+f8UB+06TVjIB+8p4ZSCX2aFB98JACat
	 SvJ6a1mPybOOx1vDEoQvqpJWNzb7n0ZRhu7U5ZYRRZpVsaywldbQZ1Sc1KkIwhCHQIR7l
	 4D+/ywEdBmV72jwIUwuGnvYNAsSJ+FimkREkYE6jQoXuUUoTpqAgHALngfXcrzo4BSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AsbMpmKz;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B55A606A31D
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 22:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B55A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AsbMpmKz
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4ea3c5afaso10553707b3.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 14:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797028039; x=1797632839; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cRUnM+bZ/4jH/icWE29Cq822DIRs/EaKcb1hhqVEsvw=;
        b=AsbMpmKzqIx3vO640sNGUweVDj8uqnWALwjrAbXw0MjcJsTL4Tp0TetGrQqx7IUbwR
         VhgVjJa2l2QxceZv/zEKcZ2XyGiNG2+zmMDBpGmuEfj6KloLd4iBDIMiRxanR6OJALaq
         iM/FXbOsskQC+nsi9DCo78m6VDmMgnlYCeo9v8qBhDCLdITqqJO2TsKwOA+2HxS4npAZ
         g1AWRgvhq8r+/oACJya/wtoQeXXCWMlrDZLqVk0GwMgCTzhYYyZPMvLWkUj2GjkelDE7
         2uEY7qMLIierSElOQkJ/51L1Rw2cAxe7xzH3WI4gaX5+TOuQ2Gw/YRMVAAhVANauGH05
         MzMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028039; x=1797632839;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cRUnM+bZ/4jH/icWE29Cq822DIRs/EaKcb1hhqVEsvw=;
        b=djkM/U+3HdaIV22j2dhvg4tvU/qzSQE/W6psndVut43X412oybfrUHwgGa8AdFs4+1
         IdmWw/XUh5G+gKFk0pF/edpFF0tjDfm19O9sPLB4b1QOeEvlkolWhxS+9pSVy/ypfMCT
         eJ5LIHibfZlanepEkbzkpmJGCs8dH9J4HCKfgarcnzhprxDMRhpyNe4Vk4RcyjYhSHQ/
         SKP04lQwOFsJOwgSpZCoQGdGmUhiMisv7CsZ09mNRbKxIeCsSo4qazHHnHAmBThRyrTY
         j+m6ejAHJ7lgP5vP2HyJEt5oJIWmN1pgWV7ForOtLBzQ1uVcyiq4ISa0qe1EdBcpp6BP
         i/Aw==
X-Forwarded-Encrypted: i=1; AL+hErEuKN55OW3DcLIVNQbUFbsTIQeLcongA85sWVBivf6Cf4SSdABJnWgxSM5Ox4asu5t6Cqw7d+z2TM0b7ogG@vger.kernel.org
X-Gm-Message-State: AB4q+uFVdt9Gwf548C8/IjcRkSqNqRCbHwZeeXkVp1g6RYB+10MWEK5r
	/MuJjf8hpWuH3mLCMd0tnsjy+0uJwy6YAugkh9eTEXIY9qa/pbKd9AsaTJat6eKYxr0=
X-Gm-Gg: AZFdTZd2D+fQHt5AKTZTQnHZRf8fZE4e++nBdlpvPVQTOQEnHmsYd/WCg3xtURQVOPK
	JufEoifWXSomzieoPtJG9MAbZoh6wsfenCs8h7GObQB/vem+1jJzNuY9ukRHNKnHW9COUi9L1tK
	tXiniXCeC/ekPYWgpw0pC52czdYfotcY5FEWdECbQ6E0dYdKioPstCYTQyE5b/lw4ke3JiaDQk4
	VXs+vcGtA40yK0lt8fzlRv17Z/mdzxUY5DQOyRRYtAVjP3BPuERKRSfX4Loo30JIp0ZauvpNVoQ
	o5+RIyy03UAk8uyczxziUXINdplmqYlFpXFNJ6hCenXB1/gur+l1Gi83xA+9HQq/OUfJqjKSXTc
	jVr+qJL1LlR2Ouxrya05nWOA3OLks8ZECeTtx8YYnkAmU2DBV0y5qsRvPbQ0CtK35X64ihDkAmx
	HtZnLACyrIvodnaCB3DSh1IuXaQjpe4TIFaKEjSZeHS56KbRAAwR+Hrec/8+BrJXpJfEQvmTiaZ
	t6VA995++vZPI0a4CICjRtUD8Gw7WR8h//soBapcanxYEr3SUmKDa/NbbXqgwnwMrivM42nxUhf
	tLOxQ2lyfXK73kWDsOnGLOyzppzvTX7BbNutHXWgSUnu2EUSJcppnklAC2gvn4Em6bSAUzuT7uF
	qyvh3VzM9KrZO+l0vFtoLBYmS4+k0x/qAaCOBqYky1h59XFOQkcMsqg9U1w7AYuCh3MeAAWU672
	oqF2kFmau7hAqPfHqJ
X-Received: by 2002:a05:690c:368c:b0:8ab:41a5:63c with SMTP id 00721157ae682-8b75eb73e13mr16468517b3.108.1797028038976;
        Fri, 11 Dec 2026 14:27:18 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:1d2d:7088:668:af4e? ([2600:1700:6476:1430:1d2d:7088:668:af4e])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebce54csm16269957b3.28.2026.12.11.14.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:27:18 -0800 (PST)
Message-ID: <c8de37533031916402df59833a93cd772d38a0d1.camel@dubeyko.com>
Subject: Re: [PATCH v6 02/11] iomap: add iomap_dio_fallback_buffered_write()
 helper
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Christoph Hellwig <hch@lst.de>
Cc: glaubitz@physik.fu-berlin.de, frank.li@vivo.com, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	vdubeyko@coreweave.com, brauner@kernel.org, linux-xfs@vger.kernel.org,
 "Darrick J. Wong" <djwong@kernel.org>
Date: Fri, 11 Dec 2026 14:27:17 -0800
In-Reply-To: <20261211081926.GB28433@lst.de>
References: <20261211010633.502503-1-slava@dubeyko.com>
	 <20261211010633.502503-3-slava@dubeyko.com> <20261211081926.GB28433@lst.de>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-11 at 09:19 +0100, Christoph Hellwig wrote:
> Looks sane, although converting an existing open coded copy or two
> would strongly increase the appeal.
>=20
> Can you try to split out the iomap patches and send them as a series
> against the iomap tree that convert the existing users?=C2=A0 That way
> we can get them going, and you can either pull in the iomap tree in
> hfsplus, or if there are more issues have it ready in the next
> merge window.

Yeah, you read my mind. :) It was exactly what I was thinking about
during v6 preparation. Let me split it on iomap related and HFS/HFS+
related patch series. Are you OK if I prepare HFS/HFS+ series without
iomap helpers and then modify the HFS/HFS+ code in iomap series?

Thanks,
Slava.
