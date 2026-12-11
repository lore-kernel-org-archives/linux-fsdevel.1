Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989395;
	b=imP9Cz3iZRy7Z2z/Kke5OcsFH4/uEL9egCMxsxftHvXTVlE49I/szS3TthE3JMVhcIVE
	 KM8aiyORXYHJ5oOdnaTMw09a9hzpTmaCjkYp7wWGgs5SpbjDy7kQmbFMMNhd7hohB/Hod
	 JxF+cI4FWj1QhqmxIG7uPgL1fTgY3y1J9w5F3lXbSxK0hv3rf7CFlK8JjwVoONqSsWWcb
	 eG9756VWqvhvi5up4F0NSb3rsIiMBK3awwlmmRhz0J1IN9H9AsRtfPFjB5abhrktbJKiL
	 95jgJTPzGrrSR0NaGAxiVKrlTPDfW52n8JOb/S1gW+uAAJFpa0lIPpQ2uL/67pmrqVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=QEDFPMHa6Xe/Z7DZjK4xoxh2oDzKWaf4wUtm7bm7RG0=;
	b=j2+9OvNNO75wkRGC/xmWJV1xABoEV2RsJwMbPEnlSB90AkIh2nUKShKGRdn4vVyTR4iL
	 zjj6DMT8kccjq45yK5/b57Fe6ZtNuKG4Tj+LnP+tKzmK9xDYLaA92GBERNlJqWfr3sW4z
	 pFHRSGfjiTYFuClDULbrePO7qemJZuaO6hQn5ZYEAhuotGe9bENpGK8TVzkous3syhuOg
	 hKbFentDTuzKpzUH4s7LPIu/T6p4b7pmIajBf6XJr8amje/SyVpSMdI4HyyTb6jNFZUI8
	 46L85+P1B7CglrEhBfgFBYvcPfDDNYqo+rEJJZNMdtRdgokqA3yYZkpaOzGKfgSuW5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="XZk/FKdX";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DA9606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 11:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82DA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XZk/FKdX
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so4328625e9.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 03:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796989393; x=1797594193; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QEDFPMHa6Xe/Z7DZjK4xoxh2oDzKWaf4wUtm7bm7RG0=;
        b=XZk/FKdX1pgwR5N2HNn1gxPW9DeVgkcsz75PFhHZ/f/nNJlrWstFN0vWFM/V2zt+ID
         KtBZDZrBLAspdaKt/LUFZhqlMLxuV9Lu86kLeEdsq5U0t8jreESL/JxqMtaCBbpVhMIY
         PF6BNF2VKF81BBwQnSGZjz3AqZZUAD/N/DTMZe3s5j7FFJXW6ScHsxfYaM86EYbFPGoS
         5ocFCM55Jf0iPjZAjnrnK4OhLBXXVsx9wWfom3FM8AAANlhSuQBPqCtGbA2/z9rXUJ6A
         j9NTiqqBPM/5pTy5IBXUzqgxfWhu/cmMkXxj4iQB2vm6b/eRA96fyO1Tma2BbQzDMD9G
         C4vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989393; x=1797594193;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QEDFPMHa6Xe/Z7DZjK4xoxh2oDzKWaf4wUtm7bm7RG0=;
        b=eDVAfNZErMFpcNpvSDydlZRx+QQYWTN9qWYxky7vLq02zhWPdivyo8rqvS/Z03aIOD
         +ImmPVRRJsiQCAb53HbFPoL8I52D5sDhG0qN3PBwRqBeHjv4XClUkhVR4IflhDPzc3zO
         bJWbAI6IZ3mQu9lrccrh1EWnWSwoEed0zlhfEQEg6Uu5L/JjZvGwAfDTc40r0g0Vs3iT
         x8YMi4dZBgdKqP3lFic6R54t1rMCMPiv8+sJONbX1d8wx4nlrUKJVQFuWfCXMd4FDkrL
         rvBcp0SUytryREzjJSPcglkCA48K9nyqNsKt3QOMo3x5LGMJwMxSeTYrSddaLdPzcPNX
         bq7A==
X-Forwarded-Encrypted: i=1; AL+hErFJcWyNW2DeS3i4dWfGv1T/ClQ9UZp0wmwcTjzdVUVrUGPJX/b1eH5jzbMAu8ImpfwT6F5uiebHHTbtUrgU@vger.kernel.org
X-Gm-Message-State: APuU4Z8tVNEcWJbte31CEWYVjz13RAYMoc9qFjCvMQFXO9dgTQnnbLES
	p0stO2hcJbp67XvzzLTiqO+bWxiJHvj7KTrH55WMBwLvtdgFlisi2RxhnTBqwatKzrE3
X-Gm-Gg: AZFdTZfVGu2g7Pf+nTR16TLZ0yFmw+ajD8oKMRMr5y2c1Hf5yaBru8fGcbJ6ZyiusDV
	EtQC6pG54NApSsC1dwk2BxTF/YTd7FL7yMmb5QbLLf92qS225SoHAcbbLv3f8ue+XkgNlzdFeK5
	l29B2ahNklB/Vvf+8Pko+Kc+//oK8LyxqNPxhT2OQCglFC92xDPgkks3rYEd4Qgp8/NFhRPLtH7
	AHmpq+J/tInkqglECxL5wk/eloaYd2C4hR/Q91Ikb5mKacmwNOSfaqxvFw6cq9yaKXMH1tF3r3a
	HD5QW+EVhv+yrcbh467otHWUEWNl5lF7pR1Kg6AgzXrRT4+Us6AD35g6nlAzAZHjpydWVbk8dA4
	aBabzTAOj5vGosfkR55YLZGx4VJdJBNIdZiV17bwNryyZFQ/aJhwAzyal65NiuVYQV5EZ3P6QWG
	I9ENfP/LXwMLPjcvNPrkYJo0qYftbKVEvAuRmEvXq71M6+q2cA/u4+N8+HJUCuybO+UVVByEIl2
	Oo0zt3bZCfhoPcgMJPZprZza1LdIcLeY32nBHls0dzs58HtPdYh3kJFcpbwf6ZBTXmCcfJdWYsr
	ix5MDRcWiGWG7vDZhoyr3ilO4AD3HIM+6l34zMXWdJTOvM4M+aMDUGMmbuRVB7UhMlQKrM4jctd
	wiw0flQIx
X-Received: by 2002:a05:600c:5013:b0:4bc:259c:fac4 with SMTP id 5b1f17b1804b1-4bc27a2e996mr41463165e9.22.1796989392898;
        Fri, 11 Dec 2026 03:43:12 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a2c6sm3816799f8f.27.2026.12.11.03.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:43:12 -0800 (PST)
Message-ID: <998c5de1bd5d11d470b127c9ff1dd80a656f4b40.camel@amutable.com>
Subject: Re: [PATCH v1] openpromfs: fix out-of-bounds read in property_show
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Jiahao Li <lijiahao1@kylinos.cn>, davem@davemloft.net,
 andreas@gaisler.com, 	viro@zeniv.linux.org.uk, brauner@kernel.org,
 jack@suse.cz, 	linux-fsdevel@vger.kernel.org
Cc: sparclinux@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 12:43:11 +0100
In-Reply-To: <20261210093745.2895044-1-lijiahao1@kylinos.cn>
References: <20261210093745.2895044-1-lijiahao1@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-10 at 17:37 +0800, Jiahao Li wrote:
> is_string() only checks that each byte within prop->length is
> printable
> ASCII or an internal NUL; it does not require the buffer to be
> NUL-terminated.=C2=A0 When a device tree property value is not
> NUL-terminated, strlen(pval) and the following "%s" in seq_printf()
> scan past the end of prop->value, leaking kernel heap data to
> userspace via read() on /proc/openprom/<node>/<property> (or oopsing
> if the walk crosses into an unmapped page).
>=20
> Fix it by bounding the string walk: use strnlen(pval, len) instead of
> strlen(), and replace "%s" with "%.*s" plus the resulting length so
> that neither operation can read beyond prop->length.=C2=A0 NUL-terminated
> properties are printed exactly as before; a non-terminated buffer is
> printed up to its last byte and the loop then terminates.
>=20
> Fixes: 3d824a46b721 ("[OPENPROMFS]: Rewrite using in-kernel device
> tree and seq_file.")

Hi Jiahao,

> Signed-off-by: Jiahao Li <lijiahao1@kylinos.cn>

LGTM, please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> =C2=A0fs/openpromfs/inode.c | 4 ++--
> =C2=A01 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/openpromfs/inode.c b/fs/openpromfs/inode.c
> index fb8d84bdedfb..bb8b28c28425 100644
> --- a/fs/openpromfs/inode.c
> +++ b/fs/openpromfs/inode.c
> @@ -75,9 +75,9 @@ static int property_show(struct seq_file *f, void
> *v)
> =C2=A0
> =C2=A0	if (is_string(pval, len)) {
> =C2=A0		while (len > 0) {
> -			int n =3D strlen(pval);
> +			int n =3D strnlen(pval, len);
> =C2=A0
> -			seq_printf(f, "%s", (char *) pval);
> +			seq_printf(f, "%.*s", n, (char *) pval);
> =C2=A0
> =C2=A0			/* Skip over the NULL byte too.=C2=A0 */
> =C2=A0			pval +=3D n + 1;
