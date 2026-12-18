Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797620055;
	b=nfIuweVu7WPdsFboiU0+CcRK7k/9ane13RNWpuH1TC/gUHSBy0E0bkooJyHW0dRFI8Ph
	 m7Nkb7SNgmsqHipvocrIRlZH9MCfojsvaRZ0tOsJG9OsEuqgEScP+40pPbU/ALv8yMuJP
	 Lq2IbH1h9xkfOpOo3kBsyIFPstaB8cHcr4dIHpkai7iaXfk75ijgPDbQkgsyfINJWHjpE
	 ZPvGWwxyCS5SKZBGPD2CsUWKSDQU3cD+du+W1XxgUaYlqXZi+AjQO132ijPC91CyVXDoB
	 IbEq2nsxAB6HFEulgH8G7ljYct7TJjdBhIkIijP8ErOCCdvrkGX7EZvXKYQRv8LiqAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WRIb5R2Un9cjn565wsMcc2Hq0EQL5kK9JpZMlfuLv8A=;
	b=gW+cS+EBnSRcHSIfghjTCkHk+Nhk6j1Yauoc8ta33TKue17WQDnc4jt2mUg23jRGWcWo
	 zafxS0h4U8TNntvm+gcI6MuM4rXrlJfjeF5p5G3BbXpYz3+6Bi0CxFEWphKllwPBaIhz7
	 GY6TXzN8ZOb1/r/lpd2CW1S8U/1bTmEF0k5y9C4gsBlsmRGTWpnM7BNUL1/GUm05Pb9dS
	 fMddZJah98qndlgowoIItG3+zg2/vvry4dXmQG9ALMQgSgj51ACm2pc9IP5x27dqJWBM2
	 3kVjJcrg/Ua0kDk9qRKzq1S+oqdN5ECRvkFfCB5omjezLTJIDVZGwNDUaCmrhBByWTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PrJKRSZn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A89606A32E
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 18:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1A89606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PrJKRSZn
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f19b562441so1289172e0c.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797620054; cv=none;
        d=google.com; s=arc-20260327;
        b=A5ZshS/6tAaQft+182ENRcf+lQyE4bmlFWARoYIXroObt6oyrmsJcpfJmRIa6Bpdov
         edyaI01H2nSlCePznP3lrgipKZR+T+xEEjX1zISAEwi16xmKh55rmfTgnSBd3JkuJJK8
         ufg+4cWeRb7MKsanUVGq90nUAk0mB/47xPobyfqFwnv5mMhLNY4jkExSYISWBw9BrJ8e
         Nkz7CaIWjHL/z5f/WYqALT/ic1/WOfS7i55fnwGePOw4Inuuudrje55Q1W86XvBG3Qrd
         QEzIzeXfY+Wndla8bxhiThf19VNWGItbO29Ou1WTM8pGhnRJ+FzUmi46HjSXP+GYg1oz
         cmxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WRIb5R2Un9cjn565wsMcc2Hq0EQL5kK9JpZMlfuLv8A=;
        fh=C9ygSEanGnHmRdNhBb1fAVqULd1T5N3yYVLjaNpFoOo=;
        b=F/n+b4Bph6evmcli80GYS8qnDofUVB1IiyCiihTVJXXSk4aUlehsE33L5MCYojlmbo
         8KBa+3Df+IPfX6EipFhovBNDl4ZR5K2i2SsmIusI1L39E957D/FDn5Fnff5orWDkYd/b
         hWOgaM0tGTUogusjV1bdzuCEDDd2H1nT7vsRpbKjfc48fdXJRfqH0XzXF+mR1hdBr0kR
         Bl1D6KaYjDofu+b0jHjwEyTMN/RCKDxG7p7Ru/mNkVZ+f5k7d3kJ7giTSpYiz9BW3mAw
         1RKyFp+quAtOCWNyXsFjZaducirjy4/cnZWNbgNvhDsEIK7CWaXV0yGFaWho/GvH2Nef
         z8Bg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620054; x=1798224854; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WRIb5R2Un9cjn565wsMcc2Hq0EQL5kK9JpZMlfuLv8A=;
        b=PrJKRSZnj8FzQAsdImfk/NNyI1vDgryofJ9FHHo/8rtBZue1vTW+H7tEn7LDaPn2mT
         3p6rHc3SCVt0Jpr0v/EBLEPZMAjBCndDSh2/dY5kQWE8NYbhL7Ylsd7VMaRjkUrhTMnq
         hjlx6tUGlHY/J5rBwbu72pYXWXISzRkpQHW/R+gpfdJAzdQ9NCSKg5wlTEgCQaIXo5Gd
         4ElkVHWud0mdIa6wo1l6EmJF/fVD4TZS89/sle0DxqB5IKIFkcTQCsyMbDcimh0loJc1
         e3jtG8tG/ycsy1bD0Jdz5WVIAnEWORLMFzFCKmP3Syv3WerR9hwy4PXAohQLs4jnQ5dB
         e++w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620054; x=1798224854;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WRIb5R2Un9cjn565wsMcc2Hq0EQL5kK9JpZMlfuLv8A=;
        b=Dja5ixS0dOUQFArAal9hIOrKLFERbadoHSeUS4Byw2hqCbbfwYlAX5ZTavt743azZM
         GMZ85vGlBNsggvjWAtowl2SuouIICB5Yi6qrqg0sSh9qyEcdFyjbp44APX7WlPf1XfFi
         lxMVjInLBQXNYUPswDOPKeYCWqSx9gD3KxpeS5SntP73vnkQld9MbbiFH1N3RCMoiAzn
         tRWrtVSSd9so7kPoAF+/NRV9MF4qIq2hHaZuKbZPgNonGghi+o5PH6YUxMyRiLUT+54H
         PiWyGr8TVJe67SjeNtqJUYBUGZQBjc3xzmsVBqxMAyIvJQtRZJIt0lf+1XE+RT1g3fKo
         IZ+A==
X-Forwarded-Encrypted: i=1; AL+hErG+flojZkwiLkxsggesJxVO0l21EHIHRDGPoxzQM6fMbiH9cfoa3aj4hTplWs4tf57wBj0F9bm6YrzMxpIr@vger.kernel.org
X-Gm-Message-State: AB4q+uEzaGnkq5HdvaQjXqgBWjVx+608aKekiZOE0mb1WqjYbDMVkJu9
	t/cqND+EQxII3LTclM+75u9+vjTryhoVUogqIAzCi9B+qFAHKFurs7QRGgPJWNJTg8RjP9Qr7Rd
	rX5ov3d05t1fjV2kVh+xqpHSnLH7QY0Y=
X-Gm-Gg: AZFdTZdn8dQq9rxL3S/PmV8CYDqXSbKauurYNR3Bl3Nw6qYin8q8Uwt8+JXRITcm53S
	S0OQCoxdvRv9x9P0vnxFhLg6uH38y3/U1+x+1NNexHOvqoX0kfgxciQs4nse3jH84XlXMN9tHhq
	Sssn9FQgEJMPVAjmDIAj786rfHyQpG9IW2dNEzkeNWxzgg26ss4cMVxJYB17k5bs1T4GQ7LwEl/
	fAAEYwaaICkTyDkakS25K99Kb8iAz4+K2RGy/rKmkDBxrfcg3T1QK9hswj4ZIvgAItwOFS4+pPw
	J8TidH2SAW78lXkNmxrXCkbH8Arf+ERik4ccwoeKb6PJq/DCoKeY1CMuZiHhytMcVIjArcQprEL
	yRXDBQpSGYtpmW6fPzD9scYZUN7EH9DyOZ/zvEXdwoxzv1ydemFUVdXlC25NzWIXuNxS9gyMOKa
	WaopeqWxbrQEu4sigCJv9QPKdvJep5Ny+eTNGsNQ==
X-Received: by 2002:a05:6122:894:b0:5f0:4b06:4c5e with SMTP id
 71dfb90a1353d-5f1bf8fd13cmr3530991e0c.0.1797620053689; Fri, 18 Dec 2026
 10:54:13 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAO=70tRTYb+MT-0Z_67isNB_pcH4kxuFTanaytiAKO=mnej9Zg@mail.gmail.com>
 <87y09mmz0r.fsf@trenco.lwn.net>
In-Reply-To: <87y09mmz0r.fsf@trenco.lwn.net>
From: Daniel <florindanielflorin2020@gmail.com>
Date: Fri, 18 Dec 2026 20:54:01 +0200
X-Gm-Features: Aa3M54pLp_Vx9GYrBg486JTMEIWCU_0diHrQ8DDsEPyK6hWsF-2QOFJq-v_TjTc
Message-ID: <CAO=70tRTmTPBH7sfQVswsSZfePypZj=4Mq1jKcm5HwP3fOR2yg@mail.gmail.com>
Subject: Re: [PATCH] docs: proc: Explain how overcommit_kbytes affects CommitLimit
To: Jonathan Corbet <corbet@lwn.net>
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks, Jon. I missed the sign-off. I'll resend the patch as v2.

=C3=8En vin., 18 dec. 2026 la 16:41, Jonathan Corbet <corbet@lwn.net> a scr=
is:
>
> Daniel <florindanielflorin2020@gmail.com> writes:
>
> > The /proc/meminfo guide gives administrators only the ratio formula
> > for CommitLimit. Setting vm.overcommit_kbytes clears vm.overcommit_rati=
o,
> > so that formula yields just the size of swap.
> >
> > Document how vm_commit_limit() adds the fixed allowance to total swap
> > and compare both settings on the same system.
> >
> > I reviewed this change. I found the issue, drafted the
> > patch and commit message, and checked the example.
> > Fixes: 49f0ce5f9232 ("mm: add overcommit_kbytes sysctl variable")
>
> You did not provide a Signed-off-by line, though.
>
> jon
