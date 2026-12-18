Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599441;
	b=Iqk97Ofgc4SyYDFi39+0SvC3wiBYwYvFmB1+WOZexzBZZfC8At9vX5aP7VUFdawOARiU
	 +jphL1CF0n+GCOlxypI6c0xynAC/0IEtgADuz/S4b0CFUcP/Wv6vGu3s2npY2W1ZQZI9k
	 /IIOYAxV0h9j9cwok6yoAwp7MiuUfwRbUDxDzt5MXbc67oSph2ZrpAlcsDtVM5QcbcQ54
	 ymGU+3aQd4E3vcETCnkl+C7h9+bjJ0rPkK+3csLm6OK1vhZlIjWowbWltbIRAEIUbE2PG
	 bzzoMnjYMRsr7pv2mQoFilhss/v4bY5e1ucuOmCyxdC7D89GQS7zki9zR8hGTg46KSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=14M6+eErNrD8z+f51dXWFHv+7O5WqTpUOJBL6XY8Blw=;
	b=LeYzHnNcii/ZOVrWlfBPwMcaNJdJYWcZIxiMP36KKiczK1+9zYniKWGgncEuNPfklkO7
	 N7kOBRgkwHdvQYCtadFclOFdySAXcMANdEhEQIXh8WTnZ2hdO6bLI+x1d4on0ZZKg6MQV
	 XLMNFNUKkRLWjKfSB89S7qGxA7kU4I5AP0YHOty2hMyD0PCgU9lVLsvazgdYsVYi64kiQ
	 NKLa3yupCpeDAS99l7jQqpwjcV61PL1dRoXU6Ja9A8vtle5yZvbhiH1MpbvyBePqirppz
	 Xn3rc6Pa1VaMmAIIUS7frSWmpZEhUi4CEh8HHQfs8S32uQpFmz59dR1kaa9pZHfp5lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OF7EH8Jn;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC87606A69A
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 13:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC87606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OF7EH8Jn
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso949988f8f.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 05:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797599439; x=1798204239; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=14M6+eErNrD8z+f51dXWFHv+7O5WqTpUOJBL6XY8Blw=;
        b=OF7EH8JnUAc4g+GSkZ3YJHgszrRM7N0LyxxTBGYZjZ6jcd0GmbANESjC+eb19wqCJR
         8mNhlnFPqNbktkFjGhOwRsAWzyo2GtY/xFTEowX0O6blfvDtXAH9zvo8kUqbriZy2AjG
         61qpwgpKuS8cRMs2SP8lr4kQObrD1GPJYvPPk6U2ZVbWjpyemKTrDD+P73PV/5nLAQgS
         gnG/QQwQViOwlAKjktfNVa8ZoD74ygxuNagWgBD9FLYIpVmNlYNxLjAvPkTFyE+W4QjO
         K+gWkxhrHvIUTG4Hp1dyIcQGHkRCahcfZyjkXkaIxT8qrNWtE6ihNuFGUTMCMH67Vai3
         tPhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599439; x=1798204239;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=14M6+eErNrD8z+f51dXWFHv+7O5WqTpUOJBL6XY8Blw=;
        b=meARt81NCQ59efwIGmbme232DfasgTTeQyPs+K7l6FF7nx6SRTyXcNOJVJNOZ+uy5I
         Mfwvd8izT8N5trjpuaflj4qhJoCoKqSIGweQU0JgqKsdUpTu23/DmTXrxgTr7d5OiAfg
         TIQaIsr/2+dS3YdhVcS/wqLlNKnsxKavaCsq8Phm/LatOA9LqSNKlmBjXh7zp2DdMP6/
         WdSXbl+hQU/IBGVahyBngGIbPFnstOd1hTTOmx7OOzOyJIkuH0g0Vh5gTlwevxJyjIda
         PeNjZfDr8FZMYE8tzBQvJqSOVs4RIm+/Z6/vVMapqfBwmdLDIz8e1VZzG3zRbSqFm6Qm
         VlrQ==
X-Forwarded-Encrypted: i=1; AL+hErF/h7Kn6sgXNBtdTfHUWttokreQxSiGVDq4n/YakzpzH747bzsVepRYCV9iAZg86gJGdyL/CGo3Wa8HVpx5@vger.kernel.org
X-Gm-Message-State: AB4q+uGPR6obzNcTPDjSIFaBKZzpGMruR9EsKBYiKQBBfwz/T6ycQ+LJ
	nRSMowJlI4lhS7FDRWAZXNYdyUm0KTTCRx8/nyfaMrVgB3Wjh4V/0x7s
X-Gm-Gg: AZFdTZeFIHCttnXSIT60wQhzMwux0I1K6kFL5/Up1ZqyvhXZ+xcRt5mkfEeKiMBkelH
	sa18XAC6ORqu4IM0oGEPIGMCNt2OBZgF8yFp7X+MWh6yM1zrMokwERDaMh8aNcSB9iA+cB/IcgB
	zgeGiQTLo+zIoWv8KF5xwWhRglB9iELa7J05LbGSW3g+M6KU/67fUnfsQv8UJzhwVbo0/1epSX/
	C3K7D+pgjCDj8URVMGmIOqWHMJLCivzeC9bST2brnt148j+OJq4whowoKvXqmeBIvsTMRidhMX7
	NVsHv7g2R1w+tjVfE6QXVr8K6nTTV68FAN4X0oKQEf8QMJbPJ5dWEPituig42TFVylPq7HVJI1+
	mfO3gZ/pq9ZQZhZOl6hwMYE3jXutYTYgiS+jeeYiekiXSTO/SrOsPWlb+T5fRZJsfSUfZmRxqVE
	+O8cdekMF5/9I1g6imcE8CMT9r+mVrXdKv6s5pe2rI3+5AYYu1EQu5e3LYIEY1+/izw4dUtZG1P
	Ic8FvJuC70iMgBAcsfdo4unKD1oahBGEbjZnKjrQyd4OdCtiurY6UbrcqJCwJrbxgji968eAtsE
	e5dMSJd+oLugFzdypy22+j5OhMtmxLDRxmAFV9bWiTr5EFnqalVVXaN3rQwKAAaApTgZ513JVgv
	CNYkudmhlAirZhep7bu0h9pVe/CnOyjtk
X-Received: by 2002:a05:6000:3111:b0:4ab:f5b0:a7fa with SMTP id ffacd0b85a97d-4ed71576fbbmr3269052f8f.33.1797599438637;
        Fri, 18 Dec 2026 05:10:38 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm20875049f8f.53.2026.12.18.05.10.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:10:38 -0800 (PST)
Date: Fri, 18 Dec 2026 13:10:37 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Matteo Croce <technoboy85@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jan Kara <jack@suse.cz>,
 linux-fsdevel@vger.kernel.org, Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Ding Feng <dingf3ng@gmail.com>,
 Paul Eggert <eggert@cs.ucla.edu>, Benjamin LaHaise <bcrl@kvack.org>,
 linux-aio@kvack.org, io-uring@vger.kernel.org, LKML
 <linux-kernel@vger.kernel.org>, Mateusz Guzik <mjguzik@gmail.com>
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
Message-ID: <20261218131037.241c32b9@pumpkin>
In-Reply-To: <CAFnufp1NeUHZ9sV=3a-mmU_NZowr6ecDpKUQdc_vkEf5nx2fkQ@mail.gmail.com>
References: <20261216165236.49641-1-technoboy85@gmail.com>
	<gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
	<07da5c7d-c883-4fc5-aa93-1c40842b3b2c@kernel.dk>
	<CAFnufp2KAY00pL0p8p=rj2tgQHxB6TATonKoOtpCjmMWkLAw7w@mail.gmail.com>
	<883e11a2-6634-4d0e-ba7e-e6e21cecc235@kernel.dk>
	<CAFnufp1NeUHZ9sV=3a-mmU_NZowr6ecDpKUQdc_vkEf5nx2fkQ@mail.gmail.com>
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

On Thu, 17 Dec 2026 20:23:40 +0100
Matteo Croce <technoboy85@gmail.com> wrote:

> Indeed it doesn't, aio and io_uring hit it the same limit, just I
> don't have a real program doing that.

If aio and io_uring don't enforce MAX_RW_COUNT there are a
lot of other lurking bugs.

You don't have to look far to find driver loops that use 'int'
for partial transfer length when breaking up a long transfer.

David
