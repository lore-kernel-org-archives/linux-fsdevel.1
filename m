Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506026;
	b=B8UYkiB8iOZXiivH1VJmXo0YOWn2vd1TusnsGt33eU6dS4plTaMK06XyF1g8csX0PXzD
	 pfhRgJYHI/HFm1CwWf4p2VUotrt64PZ2rp1jCm7N2l8nI/81jOmwqV33IQC8LKYmdzriv
	 f2Yms2La1dVCZ8DcMvTTmE3C4pnvutKIOa79QSk1ULAxww+Uy/QGjU1q/ySwIy6R0cgkz
	 X6lWUOJ5sFMvQ5OlZJMR+f/h9ze5QtvapS/nhOurTRklOe0aPuI2V6ncfcqmaHVSZ8kTD
	 TMmNOF1i+9bYqpj5BQMYNiU1Sun2Z6yFnXSXahAAMSgqFNmqieifGInIGyNCCBwm/3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3p5JNfZzd4yPlZZlO02yC218Do6N/ot4b2yszrbbhKI=;
	b=AXW2+9e/6BdZEh3fPzFIHJ9kDp+Du6kMLLl+v+WFoHCkd4HxUG0U+mmOqVoY2nvEUiXk
	 mRnwUpfJMHudXE+9xfsTSKg2iRNn3Jt3jqar11JY5dBzrNtspVIfaz0/6l4y/66HM87G/
	 0R0an8qmogb7HuVHALYM72naMAcc+EVk4NDdfddhPwrrVV1gMTgi8BsUhJWqo7D1InRZM
	 7EqL5QXZXbc7VdHrDE1SRWLCmxN7DBhkbbGfOF99M33HnoAXbB/6wkpowqEB6yDSLb/XZ
	 MrE4LtugknIDa+xKDRLUVjTYJjB8v8GMa+45vgmaT1CCLyW26c9GPhd4pdbVrsSilXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oT4thnEh;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D37D606A696
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 11:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D37D606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oT4thnEh
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so569452e87.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 03:13:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506025; x=1798110825; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3p5JNfZzd4yPlZZlO02yC218Do6N/ot4b2yszrbbhKI=;
        b=oT4thnEhKFX6o+dkY8EP5K7ieJhK+iq520TRQ8XBGRxhAmqQL/dSsdgL4iVYJbGTqY
         REytS1muXT1pFVAT2VqmRRj0fOh9FI+qFF/+hyz5+BIURB9E9fDn4cE1EcNl6Y4iMXsZ
         h5FDeZIxhYd85kTl+TzAPC04VkbJw428DXom4r+ovOpx7Btb2bdPj6i+YYD6488XHShV
         kYkNfDfF2+2jxupCQyMcV+7EWEtYpLVC8Om96NAEnEM3un2Ey82fLsyiZysUPyjM1pQX
         tTYDeeo7fCGl02xowHwtbfJ5kcpSQOd1e+6MZ0Uz5Q57ZpTeIveQbkQppQ0HwRZ+1qip
         jI0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506025; x=1798110825;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3p5JNfZzd4yPlZZlO02yC218Do6N/ot4b2yszrbbhKI=;
        b=ykdTySfdeVE2Drj9fSJZNCysG/+NaBa6vLdbMZ+C0v/kGYokMqlCD3i2jgO6gbNK5O
         t7zN2e0AZ4904DmOmLqM/smPS7SvrJkxJOHu46AeFgSzeQMHzmKD89Y8o3FHjUi8DaWP
         PqO+jdTESBbPlekJWEUWjJs8jFb+b+rSEx4cbESeBPwRAbOq22jS6cl18GfSjMSpd2jq
         e8bwyP+Y3guAO1kL5PmT7tBiS12CSS3nemd4f77H/1YrI0fUgbf+54QbtUtn9RA5gvqP
         6oXwvAwQJg427idmv88XywQ7n4i8ZRTSg2123MPRaNI3mbb6uoweHaSI9a4J8K+pW5uS
         8g6w==
X-Forwarded-Encrypted: i=1; AL+hErFsG16raGfbyqtIekj47kEk6SS3ruji9AO40JPaCXyqEfUncOaIsV72G3tSSUCVOJpnhu6stjhLwK37/C2S@vger.kernel.org
X-Gm-Message-State: AB4q+uFszfJT2pNlh2A+sbw6ORJotBieUle683Dn1H0axKQVsrxNs+nu
	KVxdsuTYTpC50joo0ZUqMt1sqvDx72GWXxe1aYWozqFzncWtrKSg1yQs
X-Gm-Gg: AZFdTZcixUfAYywLz7ThFm3Eb89Zbl6ypDK1ZlXFDAP5Nb1GoPtkwBAcJLLbXcabCH9
	j5soAdxKKAQ1TQGXqfvRZPi4hBIA9TfkQAM5yII9SydcgTOLjPPgvvQ10hFkJb3ePYYsHZn82XM
	BvxJK9FqbnTtupOIRJg1X52098D8oa2ltM5bpCedDwF7stbyBhJjq5OkrVlmg4/6V8mouMikQdv
	88A90GmAi8m6zW5Gc1YE/hY1HpugXlaa/SA/q3YQ2n0wTjVY5y4/OES4He7VIX/GGpdBJdfQKQM
	JwaeNsadKP1GufxoGrUWhq73aSFxn8uL8eq9NhO6FSE+ED/x7OdmoQ24ECcDK+AhPmC3GXmTElC
	AvN+vxfZEO3nqXLHo+7043ci39Un9CspbeP8GkXbm9Q7hyfXiWcethyIk1EEOSEiNE8IB20CqNf
	w1SBruxOQtF3udulxcWNwg7zWPnfawkbRvyKIIVkeMRJ26PaPQ5FLI3r0Lrx/WvRWIY3BIJdCEN
	WptPkkOhPDn/gVQiwBynGDemoY9e21oDw/pqwoUkUy4KscVgzdDJbC+tA9/Spe4/WwR7q0Nw6BB
	R7DTf8CeBsfPnfrk4UBJaDHO14UGz9sQeWD2iN5xsFDSYb9UJpFd9FxHCxyhiXMqxub4oR2BSZe
	eFhFJatsoLpWrahSniAxm4TAkeJQatBDtcq7lNdEqXbLlibHCiY6+OIkY6bwfgFVD6HMY43yqSf
	l6LaPyCwcafwS5k90k+up24A39Y9iNRmfQ+XRyBYKr+bWicldgdGrP9Zc3MUnThLd9luOtnM/BN
	ZoPmGljmoEs/hm9Q37A5oBDsPCzOm4AUQ==
X-Received: by 2002:a05:6512:3454:b0:5bf:b6e9:7d58 with SMTP id 2adb3069b0e04-5c55af2ba03mr266387e87.46.1797506024491;
        Thu, 17 Dec 2026 03:13:44 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4f3sm1707828e87.72.2026.12.17.03.13.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:13:43 -0800 (PST)
Message-ID: <70e8f487-ac2d-4704-ab2e-4ecc5ae07b93@gmail.com>
Date: Thu, 17 Dec 2026 12:13:42 +0100
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>,
 Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
 Christian Brauner <brauner@kernel.org>, syzbot <syzbot@kernel.org>,
 linux-usb@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com,
 syzbot@lists.linux.dev
References: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>
 <20261217100828.64336-1-krystianmkaniewski@gmail.com>
 <2026121714-directory-doing-5370@gregkh>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <2026121714-directory-doing-5370@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 11:31, Greg Kroah-Hartman wrote:
> On Thu, Dec 17, 2026 at 11:08:28AM +0100, Krystian Kaniewski wrote:
>> Hi,
>>
>> I reviewed and tested this version. Adding Neill, who maintains the
>> gadget code now, and Christian and linux-fsdevel for the VFS side.
> 
> There is no context here at all, sorry.  Please always properly quote
> your emails, and don't use a LLM to write them :(
You're right, and I'm sorry.

I'm still fairly new to communication on the kernel mailing lists.
English is not my first language, so I use AI mainly to help me improve
wording, grammar, and clarity. I also failed to quote the relevant
context when adding new recipients.

I understand the problem. I will make sure future replies include the
relevant quoted context

Thanks,
Krystian
