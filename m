Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797301428;
	b=0+qOJzrl2DZkMszGvTsR08zfmIPx18DrZSbOc8LFqaYjHyJxt4w1JVvgRhSBSaHYiAw/
	 vL3W7c02VJ/wu8oDWSnOdKUZcG5C91QzLxaetb7XHQbENa3wwKj6luzeu4PDaci/t4uii
	 WR77/Mh8GK3Tbmxe4/9Juow01vCHK8Q64B+D9ce56qId2cyNE9ICSrzqakAMWv2PgXmad
	 kNE/mRn/mTaeZdDamiYxpnSo/HYUECjQaD6VatWWy10j7Jm+ba5xRAlzJDIhYbyun4TMF
	 lG0+e5MC6v2FpVrieBEBI2jjlnwgWPg92CmjdzGtv9npP7LjiS03/uucTzynMgCQBgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KDUBsNtcTk+iwx4WBXTCI77v7XxyR6Ixflx/9I7OhPw=;
	b=mnhmEFp3WjbDYjCrl7veWZ6tNMXpknUUAM9m/DmIqDuY9Ov0cVnGQ8+ZJ2h2vbL4UjVU
	 tqsapOvdIhFPllIa6gYTv2Esg2nd4VAh8rhypCDzxDUXtjY/+0fE6CEZt42oGEBU+eC0E
	 8GQXb9Ou0iL2UiMLNja4MVc7RfIiWKPEau0UaKYO3Fej2Z1r/yeTdZv4NuGFAIjyntDfc
	 /aZWKVa0Qqugd0x0EcdCQya4J5dq4pOiHTA7wcaGD5T08+aceKSD6dG8ngT725AT3Fx+U
	 QahxfyBiGjiVRjf8OyN09Ks3AxFZQKWslHI0gPSZNmYXz1IvuZiQQ75lNicLEyFhSww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5OAUf5e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245B4606A322
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 02:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 245B4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5OAUf5e
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b02b618e6cso407171fa.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 18:23:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797301426; cv=none;
        d=google.com; s=arc-20260327;
        b=PRKP9yyhsSNwtLGiY65apyPvkpu64XyUzu0ZPIKTeW969lr8G7afViltuynkGSM3D4
         /9/283eExRDLq2a+IIpOPgV5ek7qNUiZl1EdTwJa+a8DV9ggyr/I42S23Rrnuhx6IvUf
         Tetv2Snnh9sGtCXZjp3mGHdMDT9akwlOgpytJjzLsDPFNRzqz0K68Lsqu5VNue88WXsX
         t2ZdUvR3ENpw07XV5thF4crlQVKuh9cRMoTEp7TDZZh/lUYta1EjZH1alJ6jvhFZA48t
         6NXXzp2WGpo0FhvxMxGDDyHM0Jd8d1uNrif61K5esCW4GLj2Vi+kFTWEpXoJG4lBHsFo
         VQmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KDUBsNtcTk+iwx4WBXTCI77v7XxyR6Ixflx/9I7OhPw=;
        fh=PNn8lSC81/z3F49aO4tceubAtM58n31qLJd8kWkudUc=;
        b=CW5SQOj6ozmXNPlQ5Oea15a/O/Dz0qdSxG0eWipQ+zYVtjc+0gB0IwU6waYO+NpoLX
         heajMVfDCYcf3ea49FhYbTHk/qSK++/1uBKUeKX2KmKooccDE2P9diHinSpOSqEClOK1
         +DcnQUeTsB7g0IAunAc+44rr5rj5e8q7VI179UdJ8UW0jFrLB9Xu4BsQh0VQQkl/MisV
         kPBq/Z4VdCLhACw0AQCPN3ptf13Ct2cNwJqFRleAr0lPOjfDxBxzUCnMfkfmmDShEKNQ
         DUtrg0/csLv9aI8Ju/362b1k1OZgQbW796h23IO+1r03ayC3W0nrBQ5RXLX2YTJuBKLH
         +4VA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797301426; x=1797906226; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KDUBsNtcTk+iwx4WBXTCI77v7XxyR6Ixflx/9I7OhPw=;
        b=L5OAUf5eVLDnmLr0CO2fEMQEDtG3YYTsQUuQUg+ft8gVBeWqk/PeqC87WgKPXrL1UP
         wE018eUNJ1gv+Da5XlDWPB5X8orDroXBvaI7nlVuAU3Aby/aeuReZbrnpe+uATGgcerO
         pGziBZIEPE+o4xMaOzEScCnyg2LT0VGx4ejnf3aBDdhpjA21hXYHg9mCpk9dpC0TNjtw
         wZ86kWodN+FJ/9AH6yARqgPSbd1/XYMRMKnywmDRego8Hf+E8iiBMTcN+ThIdybvuMKi
         NDVhhHDwFj20phbRhK9G+WzPMdUSL+j2TMi3SWG8eDfsHaCK6pxHve+063TDoumProGZ
         HH/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797301426; x=1797906226;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KDUBsNtcTk+iwx4WBXTCI77v7XxyR6Ixflx/9I7OhPw=;
        b=Gj+0y+1QFjD8os2y8ms/cf3ZpDgRdj8zzab0w+mRJlNVnioQZR+VsARzYJrnSs6l42
         9B3OJ4Uz364M2E+XnerrlmzUIxHg9ohcvzUh+u+mYpZy0If6TSi3akugNblTrvqgut1i
         cz8dZdcD0g8V3YLvxwY67+XtnnvF2s97WHtU5BiVNKngvx/nswTNSrpi/yj0LTj/NEzF
         0k/HPPLdr59E6ySF9Q1mCt+Y5PQASMMv5a9MgUEU62FnoXkFFGyl6nvvkF5346+iZ5KZ
         KQJwW2l/KN/f5iQj16r75hG7W7gA4u/JyYDfnz5QDSCzYWyQ5sfXBoV3i/OST3Pya7er
         3h6w==
X-Forwarded-Encrypted: i=1; AL+hErE4uUB3COtWWPHBnrKOOuWc4yQVvdc50b/nGRcNF1zQQjiNUWLiN7bAgo7xcxq2HK5haePHhNv6z8IT4C5p@vger.kernel.org
X-Gm-Message-State: AB4q+uHuh4wp8IXhVkAO5AJ3u5jap7MGdq80ir1j1/3JKcnwMuK1o48f
	2tsKnt6di27OS/6Lh8jZ/a+Y3SWkjT7Mm/Arx9aTktlrafKVer5cfJR/VIeEef/HC/ay0I/wdDZ
	Z0o9RHOS4vxfyYntseKiavKUJBwbb1uM=
X-Gm-Gg: AZFdTZfWCpNi4LtgXPXoucU4hc1AaL2YXA43ol4upsvWWWPxHt9ZVonzxn6E/G7Cz7x
	+7FK8BERVojRJ5p6viD8z8zOsXhTZqiK4BqHhtheDmUh8RFQSnBDr8zC9cJdaz2zMCeZAqv3ARD
	8u9FDcdqDtbAwx6/7ezghmYb89eqRXgpevOsv1ERl2/4JztphLcneqpxJm2bkrJki8oWg8OkfDS
	J4lLzm7yEeLhnPejhrNFbA/hFmbTPS7m2w4p2eaZlLiWmQ2AqZVsujFkzMfyiu2vxgvqaUt+0+n
	T9ZoVyxz2CZweClhg0TVcvBQ3XXFobYTxANmmk23fImodCmYdehCVdWp3Fdg62OagsUAGwjz9zy
	7TtZHBqYLyMoaJZ9GHAxTJGBoy6CD6ikQUGK9zV+yleMtq4NHK5T/epmbOwYKuArQEvvIOmMqJ5
	fVbKM6A/LnfALwRGLWBW/mwNOTjjJFFsdaZ0d2ec1Ct2yerMZmpKp+WOr5wTr/+SaiD0u22QQvq
	a3z8qPoxbRGFe14q8nJX9qipQvy50Imqo9pCHBP06Ihe06yNAzDv8Zvol2Nvm+o7abwkSwx
X-Received: by 2002:a05:6512:ba1:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c53ef9ea6cmr284354e87.3.1797301425896; Mon, 14 Dec 2026
 18:23:45 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112185748.8877-1-da.gomez@kernel.org> <a9955f1f-83d0-4447-b757-05458ed6fd4d@kernel.org>
 <CANiq72mMjSgSDCZRTRayyjbvvxQg9WrEPnks5ksiOzqvXbfcjw@mail.gmail.com>
 <FyyLORpcMX9rWTuMA7yLQobeqAQKngY6JJ7kajb2Oz8lo60mvFtdOn86Jn9e0GxT-Eg4ulA0UkLs81L_VyhOEA==@protonmail.internalid>
 <20261210155852.GD1855835@ziepe.ca> <874ickoy9f.fsf@t14s.mail-host-address-is-not-set>
In-Reply-To: <874ickoy9f.fsf@t14s.mail-host-address-is-not-set>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 15 Dec 2026 03:23:34 +0100
X-Gm-Features: Aa3M54ozmGFXyGNNvzMBkBYdbxp2OF-n9oUNeH-CY_EI64TmBoqra8Of9XNAwd8
Message-ID: <CANiq72n4ja2UunPrM7z8W7PGozNGHe5=MNWyxNJOoKNu=yoqaw@mail.gmail.com>
Subject: Re: [GIT PULL] Rust XArray for v7.5
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Daniel Gomez <da.gomez@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Julia Lawall <Julia.Lawall@inria.fr>, 
	Corinn Tiffany <corinn.tiffany@inria.fr>, "Liam R. Howlett" <liam@infradead.org>, 
	Philipp Stanner <pstanner@redhat.com>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Samsung GOST <gost.dev@samsung.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 12:25=E2=80=AFPM Andreas Hindborg <a.hindborg@kerne=
l.org> wrote:
>
> I agree with the naming. We probably should rename the types in this PR
> from XArray to RXArray to avoid confusion.

Alright, so I am understanding this as happening in a future cycle,
and that overall we are all OK with having this added to experiment
with it.

I will pick it up.

Cheers,
Miguel
