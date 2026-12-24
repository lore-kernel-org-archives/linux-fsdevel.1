Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087440;
	b=Bu6p+wCPd4gy5p8JL2hHxdehaSC6xOlUDPldp6MCdb36XP0EZPF1Ahms25XiBTOAs4bF
	 o1tXqla9HjmMWlZ46d91jLOgg8yIubKNZUKqE2vNl3/kpTVNXk+JU9JVP6pfzOKKEIKto
	 v5LfFtnEg7VB6HtOiNHO0SDlPDoYbLBA/EeoMDmpvPzX8PGf+hPHs9Aj4lOIeI5Ta6vBV
	 8tAxsrDdHrJ50zRmeRl76CW2nk1a+Hx9//gECs/bYG8KawZjH0JTqU/cpCsW5eRDmyDYV
	 QAF747Uz5trNfdMraqkbArpU0ga/9Ivz8joogtvb4iwy+6acnlSndQzdtGcoeQHHd+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=1Dc122ldn8SxgjbnGi+KO9yaqKV1GkpmVRqTWFS1488=;
	b=tufAmNPXufYMQ1Jer/Nd4lCBYlgsQ3xyGFsKGoSQOmn3EPdvU43izDHvAZ1+fsqtGHs4
	 VarOwNGgKyXS6CH1/n7/9ZQJpC2+KL8XlbfKeoS0d//zM2vbdGxpJzYrSt21WTVVBHpPn
	 2a+P8p40uioL1ReDLa5pURJ52H8cErIta/J2XFanDI47XrrZtD7Pw9QQGH2N8YpVPdGVj
	 HkAXQRqVmmXeu/7fIVuDHLVGtEeKbJ0+5yZ31fabrDen/uaBbL4fV0xzb2SzemL10p/oE
	 pV9OZtNRH4IVklPinqOp0n5OROO7NWj8Y6YiP0x9oJN8n60OgIPWaE0KazUSryHN6Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iEs5hibw;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70E3D606A31F
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 04:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70E3D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iEs5hibw
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38abd922fc3so3938653eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 20:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798087439; x=1798692239; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Dc122ldn8SxgjbnGi+KO9yaqKV1GkpmVRqTWFS1488=;
        b=iEs5hibwBoemz8/3/GgYNLxiCq7mhWcY0aKLMplYzmuWlkFAB3VD/jUE58TOW2FxJY
         ouKXngo2351+n0wCVvae4UsdLPeBMtS9MLbDqc2z5JnvyNOlgfDCSYdfL4ehp46VVFPr
         GMoDq7C+hRDcKN25STbiWzzDltYPzIfATUieXDuhkSYyT3mZMGilhh7u7bMwH9IBADEC
         awuGnWdOs+E3xy/u7U4xgmhngHLFBGSRxJD2Z2SxeX2kVFsnapMmQqwMYsDB++wiXK9Y
         pgToPQVYvy9g7PpaifzgXOzIaCi2LCPoNI84zfhWnsjx2IWKobQ3K8fGXFLB0EeOgcZ+
         wdHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798087439; x=1798692239;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Dc122ldn8SxgjbnGi+KO9yaqKV1GkpmVRqTWFS1488=;
        b=jeDfzB08+hUMV0RoJJ6F+lVh9tkDYPRA5DXVq0SN+QcnoEeoSLaSZInjSgsz/eAiPq
         C7RGD3HL9t4kvl1ZSDce1EnzmEUgkVrUoYlsjb6WZEaIZpb9m9DqkHSIjAOCPhShylq9
         LIAVD48mPf4lsMIY7A+aZKC2+y6UlOgJOGz1f69ZgzlR4HhuuWEJ5TCf5+9ljgbgtaPH
         aMYnByB1ZrM/fQZqvjGWH08qoP4d4TNg1BjAWKrVXY4LwbSqeH3p9SLMMXvCzVqLZ/uI
         z0Vj0FRwllgz2jU4WSVidaZabPfcov8uIuXrOyLrfUk3GcBYFl00noutf9ImVSl49Epp
         /7Bg==
X-Gm-Message-State: AB4q+uFfXg+rGX5ZOFQN4o27/YoQGgRui+jhlURzPg385ghHX47vFBXI
	GDYrGcCBIO7o3JT5/kDR53IUQTgM6WXqMztbN5CrmH5NV5WKXP8WF1rs
X-Gm-Gg: AZFdTZd1ZXfvn9JqaitkLK+c/RqfYS9zcOxJyfLHlSobuDLlKKCJbMsIx16soFw8fpP
	OHdvjSGo6pPkts2J4NWjR36ZlP+KWh4kN2d2Ncpogz5ieb0Yn++R7VWZh2mYvuWfpk7lYZRHBlj
	s8+PvHXLP6bzfSpikRBM9C0mkfrD7DbvlF+zBWh/u/gRC/AE5BLkN1U9fAzaBkYlb2ojd1GfXLT
	PBtJeUfZpMvLox3gKYs4KEK+Z2jf54SuPjEEM6IvEg5GgvEqzQwnwkB00qwl1s7CJuygKO1iPAX
	esH5lxWDguqBam+K75bBSvYUJag5WLM7wSpCv9akAYQpuccB88zuwDYTkp1VsdahPWrTfu6iv2k
	lyAbUP/N8mpHlnf1KXibto/CCMKrytRHhyUcPmyfZn7jvakGAmyjmCN27C2ybjb+NJ7pXtUodL0
	Qk+LHZ9qnu4nTGTO0iYdZxQTQJ2LyuTD6BjBvOM0aK91bKbc3SuuLy/annKkAhKvzHBO34f+Ukh
	yyUTiw+9gNVVVAgkACSv+4O00Ni7iwyS2QB0sEHyUsat+G0/Va/+iCM84JI99RNENcQU/Lpd4dW
	+kHbQPyH457biHfgQ3eBINNjEXwLkC0gQYYA/3KkImKyTHBH0ZL3B5EfeAQ4Q9CGcRpH5eJiFV9
	0
X-Received: by 2002:a05:7300:114c:10b0:386:c6dd:261e with SMTP id 5a478bee46e88-38b278b94e6mr6838292eec.19.1798087439504;
        Wed, 23 Dec 2026 20:43:59 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm43070493eec.4.2026.12.23.20.43.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:43:58 -0800 (PST)
Date: Thu, 24 Dec 2026 13:43:56 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Victor Probio Lopes <victor.probio@gmail.com>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] ntfs: RW mount stalls for minutes in ntfs_empty_logfile()
 after Windows use (7.3.x)
Message-ID: <ayyjDEJJhjoPO9ki@hyunchul-PC02>
References: <CAJMVJtSLXcMaejzfGxAgm3FftJxwMXi7sN1-QY3mm-ux9RJ5EQ@mail.gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAJMVJtSLXcMaejzfGxAgm3FftJxwMXi7sN1-QY3mm-ux9RJ5EQ@mail.gmail.com>

Hi Victor,

I have sent the patch to eliminate read request while resetting $LogFile.
Could you check it?

https://lore.kernel.org/ntfs/20261224023438.2840822-1-hyc.lee@gmail.com/

-- 
Thanks,
Hyunchul
