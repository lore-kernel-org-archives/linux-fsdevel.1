Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570327;
	b=w+vkxXex++OvKFE1UsV+McLtIQeCD3E/e3FlSD8Gw3WOQcvnin3OP4pc/Eo1tj8a97K/
	 E2A458UyMKkPuA9bUlIfKCWPC2rVlFOrBhjPurFFgbMAsjkPUL/ZvcYF4C54TP6grsr2r
	 EvSsdC/bFmrdgPGIA0fCBRG4/MR2raBEkk01fRE3T5EeK3bXK6ohh6cywklHiJsZFe784
	 1Tjw7wcUxtE0kW4pysh1zBwZX9VDKJGY7wslgs73CfcYu1SsUUwoAUjd4mJn0KM3CbekF
	 QG274cPk9XTTxChI8y4GSzpMa32V1HHNb8OOBCXVwxAqqDy4YWUjvIZ65G/8nMeCHhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=3IuzAjin7A1Ik3eOIM6cTAS5sUNPN6eFVlSxNc0PY2o=;
	b=tBCvyQb3jk5zkjDOBiOEF4f13uGrpu861/LWFMD0OvPD5Bd1nG+I6VV3+oXmUHtibdZH
	 WTaVOeveaMT9fNLKm9XMD7w5eOif1ZMa8YyiXBigEJlp5JRSL1cv5UR5T0QD5HR4oYaH2
	 TdrdQ4odQrRchzgCk+e3NFfWGWyyrEtkqMK5YTZDOOTNoj+9yMFwUls50r/OFs2/XTQGY
	 RBVdqb49xrtRXEUEdvthObr43W8Fk0zXLyc1BtWvq3gnrradmqc4u1RyPRZINXLLAbvgS
	 NaCUa4xFBBuXcGfXe56ICfHl/xVafSJfJ10sOdP11oYSQrqOx3ZzoSNXYzD53j2QYoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=e72RWkpB;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D8FA606A31F
	for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 18:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D8FA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=e72RWkpB
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-6827fa4fac6so618869d50.2
        for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 10:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798570326; x=1799175126; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3IuzAjin7A1Ik3eOIM6cTAS5sUNPN6eFVlSxNc0PY2o=;
        b=e72RWkpB/36ncYjdP41DNrg6fgbZ8x9B+YDNNOjiPI7oA5jXh99oU4BMkC0zqnARlO
         wP5lYesTte7GZ0rOAO+BECCMjx8xbVzYvElraAuQm6+Z6V2S7cqvV53ACam1Fu4LUIuY
         xvCkfjR3czn/XfTJoksUdyoeANreUAGvRwaLIkn9hsYfUNQmAV7i5XsEvA82Y7rcqxnS
         Dk7vrgVCMNUJjz/kXDO5Gn6NwHS03v3p3NJWYWg3ha7rFje8Hte5vV4pGr36ygMeDfcS
         zEpx8BAaN9nD3omjOUF+uDaz/Xljw62X5oaxcnPhrLlz7QwmO+zRDiBNVwYIajwTsb5/
         sbQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570326; x=1799175126;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3IuzAjin7A1Ik3eOIM6cTAS5sUNPN6eFVlSxNc0PY2o=;
        b=HR2o8HN3IKXD6X0AzmMAnBd2y4JB7w/iUWVSTMcOawLrfFXEKqDHGQkCpE0EDPINCB
         D+gwQP6OqdCCyzJL4g2UrPi+M01f+Dup5ZqiU4TvJW2MRgW5aC6mc8Qno08vHWpOnhr9
         r7MMWw6/b9mjAWd3FijzDAuIKNaMfCVDFFyCl1M4gveGuPqklgtles//wAhKm3eHmIaz
         dhQtQ0SiYe1/xnDlEIJRKI41VuwaMkAt8yN8/0QY9pRuG9OvCJ5yaIZKEkzhv4y4mCuK
         918DNPrcAWUmTY4FpzTAdrpxaMnAzwUJ3Sq/IdFTOXCsZDC0+d38BjauKaNUV6cnDEc5
         QILw==
X-Forwarded-Encrypted: i=1; AL+hErEgUNE3w/GPcrlR1zIjyDLxehFzUVghMWaRldE7jTHyflvtrufObCCgXIDwrVlyssPY68rVU98Uf+XkIO6j@vger.kernel.org
X-Gm-Message-State: AB4q+uH/re9/EmUgETpRVTprCGT6t3c+d2hW6LvFfI+WJjV1wEfesyjo
	VYQfNRTBffCXmIpaWq8ugpcNOyPcKj5nJT8gko0O2J8dppbgUMTi14HJnrqgXLTOvm2hTjgK/AG
	kLC8H
X-Gm-Gg: AZFdTZfOfyxrSCMZqE9Ug7rD1jqdYLUEMvFn2Wy35kZnZq9tcvHf+VX4eqpB702+aVx
	/dZczI9tPe6/jglhZDjuEvX9wm52c2ZZKMTOTufuZBAsjpYAquxL/4RsZypVFn9AOwRWneBhm9l
	unI6hRp0cHMVmw7l8ZtxXDRCXepPmhaSP8VlRGZmKJCCs/4gTpPYniSaGoMYLGifTRoG/Wj+Zbl
	E1Cz0GqfHy6gLsUplmubAt4AHNp3hvz2DHByMMwTSSTvybedh8//U0hMXvBNnfCyeu/g1QnCcjJ
	e9MSATpwTqIKpLlZrTe49sbrIxmaEmTVSZTZEm98WtZkPBsILWI53+93nswJUQHdF9BX4y1UF6r
	X1BYfBsrR2nCAFgyBjFkqhci7K3HQdfc2TBKfv35zbzDeP6zXtDNQnIFX3gOOa1IhLXHd60jMA9
	H3DIEuK8+7tTVr7OWh9zEs0qmbf2CU1fGALVxTRAABU1eDlgBHdvd6h01SaKmGCs3qaVnYzrmIE
	rNeKXpBuCUIFxxSNxUrQl2hqCjBUXM2x19D7H9M0OQt490XYN03nGz2+L6uHuUdkNknFlK/KXoC
	uWUYGW0kuvOjsGvHdZ09ZOcQOpl5s/tsF9U2uqBShx6u9BhBOlEiMjiPFJYw5fhwznkvQUJ4cnH
	RLOAerRNfXsxHB3q6DiuQXXNjaDdCLvrDfYyuPLPjdPR1apygflcwffCwd/oIu1vMv7VIUZJOsm
	kR13hZTJZqbwOHfzFf43UEsLgXAC1+yLXECrGedjn5RPvgy1ZEUg1uKWiOKRwPqzY=
X-Received: by 2002:a05:690e:1c1d:b0:680:b37f:e737 with SMTP id 956f58d0204a3-6820e9971eemr6847187d50.13.1798570326277;
        Tue, 29 Dec 2026 10:52:06 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:dd81:e679:235c:5c81? ([2600:1700:6476:1430:dd81:e679:235c:5c81])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e8949b64sm12888216d50.19.2026.12.29.10.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:52:05 -0800 (PST)
Message-ID: <7c2bf3d7b0eb34609847639691f66a43b84aa2b4.camel@dubeyko.com>
Subject: Re: [PATCH] hfs: release allocated blocks when writing the cached
 extent fails
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Davy Felipe <davyfelipe34@gmail.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li
	 <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 10:52:04 -0800
In-Reply-To: <20261229141307.781-1-davyfelipe34@gmail.com>
References: <20261229135901.763-1-davyfelipe34@gmail.com>
	 <20261229141307.781-1-davyfelipe34@gmail.com>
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

On Tue, 2026-12-29 at 11:12 -0300, Davy Felipe wrote:
> Hi Slava,
>=20
> I did not add Cc: stable to this patch. Commit f278d04be3ac is being
> considered for stable (AUTOSEL), so I think this fix should go there
> too. Could you add the tag when applying it, or should I send a v2?
>=20
>=20

I think you need to send v2 of the patch. So, you can add stable tag
there.

Thanks,
Slava.
