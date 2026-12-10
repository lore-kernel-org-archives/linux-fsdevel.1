Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796942966;
	b=5WRrd1ol2J8URbvbbvvs1kwFMQilX3ivXpBb3h1hjbt8Rv+w8B1dnkBBJyiC7Ha6uGPI
	 cR/EufOg9MQsgmxerUogpizbSkDOAspWPLs6unrkD78P6IkT4e4QstTQXMMJgPhmpqZq/
	 DPXflpd4UYAP4PAMAD2dspdh4RLeUxefPpwJ+dJwRcJH2g6z84VCpejsclcSCw5VCqwdR
	 /0CevoTKiKjTL915FzRy3ttwfod328ubXswLb3UZU7qh0woZtnAi64hPAF36rp09+WcWN
	 vwg2AQWABIHAnENKQlFmPkSwR1wuk51aHmjpc9lHRjTfwKvBY7bbnxLTATujwcNdxHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dcXFFomGftddOfH3kKwtTrsFW/h/0A3kurO/e32MQsQ=;
	b=uR1IxiPkOMVowF4wXEQuIScrLDEFZ4HOgcnSmbb4YXjGW0b6qhoMINLLV19HwEw/WgEl
	 /1nA/PSJBUVfLHzXe+rlSOPDsMpWw6loqlmtdJWnH5TuaY+PB3Jjik+g7sxoegkSq9wJL
	 QXaJ8IGwXQnoHDVsmRlsAU4lguE5hk+p3jtHdzCrO+u5MY9cRGBiyZFRYrF/v7rt5QBVZ
	 pOmGXsLlXJjD96O6m3g1U/qHgxYJAt4ZWMk9KMffISS2eZLz7+H8C2E9foNlW7NKB0Q+9
	 Yc4vxy8Zh6c8v/slFzFUQHT3M4e1U0NqiaX5mp7uP6S9qNcNHFEiwP0o4xnjQNNnbkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VaQ9/MnW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E05606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 22:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78E05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaQ9/MnW
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so7409f8f.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:49:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796942965; cv=none;
        d=google.com; s=arc-20260327;
        b=D39jG2LGDY2iYhCsBGcNadgfcUyCxm5fNaNs6pfZiLIVb0OHp21k2TdMqTJENN3dZ2
         FSBKk6vQB7UqrrJxn/WXWSHVgs2GMoS784l8i1/GhDlCTPANvl0KC9dFGVkI34tAulBI
         cVeBfO/J7yWh5HVsjlNP3sGWCCJ5xJg2VaGnQuS3JtkhEeaZZC2czWg+lf7FlNKxmuO0
         jYMAIcQeNBLr/ymZw4kvhUu+GcPuWIWq+K+cVSimNYO/QfxtrUpR4jsysBx6anIN/4L6
         xgCQGvxwOjRW9XzLa+1lGkPTgZZLArfX0OujhLIdq8/7M2JVuY/ej3qzBfxaiCabLJ26
         PC8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dcXFFomGftddOfH3kKwtTrsFW/h/0A3kurO/e32MQsQ=;
        fh=+G5YxjDMSbh6FnpA0Sk6N0V8DW1fIxrunesEFiXPxmo=;
        b=ZqeA7kxssQbZkIZgMSjEzTN9Ay0KrN6BSq02vYpojAO56P/cBecFDEyAmvhhsVp0Bk
         FY//6qXlTbci20C8NKjbxNhxr0JidjbpsJLJuGOqjeEXkggPbwjeSBtzYM8Z//Ah+MHp
         xkzYyFFwW+FuDc4Ysyt1+hQG6tX3g5yIevFW2RIIz9FX/2TBz/vGc5kc50w5um/F7lby
         /mP3Pqnqoecnv+4kO4KJcxqn3rnxSzc38Qo8+0y5LCYL7KsIvv23wMCyakuuqsiRWMst
         VdqooRIyHpK1d+ZO+p+WJS4gcQn07AMcSR0fb53nsqrTy5Y0zXCCSkzI53HFzDy+ZaCk
         VTmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796942965; x=1797547765; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dcXFFomGftddOfH3kKwtTrsFW/h/0A3kurO/e32MQsQ=;
        b=VaQ9/MnWBkot3TzmQx9WxbAvPuQTdY9w9UyXTFYSAnponZU+0H9p6b3Rp1fObBNnMw
         +J+GybnYT0DgCi6JGN52KNWRPA6rSk2AIwL2CqhEVG/Jk77rYOzYwRoPDbft/dTiqY8e
         C3s1WwDT8atFUU3iQ2cs/kKaavAy70vdoNUneyHu2umZmZo8PACU3YmBTOnnVngq/QlK
         0QxjEXej1x2ARqi4/F44BQ0if53rqB1OTxh8i9kwpRjdD9sZXZCaGTi2FMF3pj6MfXdZ
         qW+fRONMNtaQpumahARckmgtxD7+YiUOY6YBxfnpQCNGaJ9YkB3lxCvvn9RWzW3pQuWY
         WtUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942965; x=1797547765;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dcXFFomGftddOfH3kKwtTrsFW/h/0A3kurO/e32MQsQ=;
        b=ykUXpcufGFcHzs8lq+g+fb0Olntnz2phSuA2V3itcfquSpBsCHIbwEARTemJuN9AQk
         f68C3mwuGZ4g3bbU4saojP4r9ytELhmg9Dj23u+OVQ43s4kiktWn5QQESyxTDq7uRzgT
         vvtz0DfM0KpFOR5u1IrAT27j/KRyo1PEvKo7yV4aAajyXUZK3R33PP7g3JfjYJozfZya
         ggSziqG+KTtdjlI5KTq5G3Z7jxc6wWtMcOyobaCi9wr24VquhSQgmPUUMS6jrNChaMoD
         /FQN4TnPxQrZOkZmOveZPG3W38a+FkyDf63RFpGLLPpGoi6JLGPoBHzGZeTouUxKgO4G
         b/fg==
X-Forwarded-Encrypted: i=1; AL+hErHnrYuuvXnE2B79lHaiYyVePh326tIrLQo0/+tq+jq4m29eTj9F260WrIdb+X1YGVZEH2iAxAHhgSxlKmbj@vger.kernel.org
X-Gm-Message-State: AB4q+uEoyPoRZxML7yCabw3e42x3tuMEgkZtUT/WDA3Ya9M4UH0RCyvF
	J4faw6Fdg4WYuqX0wLgyUWy8q05PuK2dI4v4QTr9Onr6DkzkuRTvjuhyAXYWF0UFpClIIq9e2g3
	/tKGwnMp9z2JifOPEMovOmZX5YzL7n8bDEwB9
X-Gm-Gg: AZFdTZfoGVFzN65onHnZ/+dbQW0U8paD3QP8eppyUbOuOlYa7aLBF8+qKnIXyXjhyw2
	Lfz8omAtBjiO2o7OBRHPgOKGj8jodT8AxW0wqOcYKfdiPn5oqJnLrhgkJ5LUwZaBgO++tO2KI0G
	Fasj5Y3S1TH+CXx7YnnRm02XpT+rKwlaPx/BESL0O3RH3GtnHmtkEJwZNefxuO1kCCT5DQrqNfb
	r4EpMajHjazyriLUV/72dyVIIDrYpaSFY+MrOoswkv6G8YXHzFBzA4eT9DAzKo7+FZYT0nC834E
	9h65plf+Z3HlIjW1XRglq6Ur1uOPoE50/9hOCPNuBlU/fVv+OvbzqU4iQMGSmYKgeC7uFDYKqJE
	hKAvxKyEdunVVZzbsGaO7W2o+WlS1msNFZf+lPht7hGrbMi9iCIcw8FyS1Iw8OwJovNs/5kcEs+
	N9WU2LGf36tlhP5AqRXBc=
X-Received: by 2002:a05:6000:40c7:b0:4bf:2fa1:3c44 with SMTP id
 ffacd0b85a97d-4e372c6f464mr278055f8f.14.1796942964820; Thu, 10 Dec 2026
 14:49:24 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210163016.3875630-1-hch@lst.de> <20261210163016.3875630-2-hch@lst.de>
In-Reply-To: <20261210163016.3875630-2-hch@lst.de>
From: Joanne Koong <joannelkoong@gmail.com>
Date: Thu, 10 Dec 2026 14:49:12 -0800
X-Gm-Features: Aa3M54ot2BLOH8aDHY9dKmbZMYoj1nfLY8llFea9FYP_1ZIkAWID1Tqcb3hXM48
Message-ID: <CAJnrk1YzjHgo5zFFo278DL4s5kHidSH71vaK0g=x2RKzANpS_g@mail.gmail.com>
Subject: Re: [PATCH 1/2] iomap: factor out a iomap_read_submit helper
To: Christoph Hellwig <hch@lst.de>
Cc: Christian Brauner <brauner@kernel.org>, Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:30=E2=80=AFAM Christoph Hellwig <hch@lst.de> wrot=
e:
>
> Prepare for adding more submit code by de-duplicating the logic around
> the method call.
>
> Signed-off-by: Christoph Hellwig <hch@lst.de>

Reviewed-by: Joanne Koong <joannelkoong@gmail.com>
