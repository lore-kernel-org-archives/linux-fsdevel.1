Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915701;
	b=F+XcdlCsnZXqlHRQiKICwXXYYEJn3C2kECiyZCrkJ73BLam0QAJahQ86Tuv0+/GpVeEK
	 xrfVCXKa/MqJT3NtcmMQJSGMfUqS7PwerItXnXJviBER4Jjol+eevTs7TgWqmIAlAYTCI
	 NUpdUVCYuWWqzCfMzaVv+u36AKk0r42LvxsC5vMcLsNiwoDb7ADoUonq2OE0WhxkJAD/d
	 /HSAxlaV4qb/4ODaOaM/MUxyvgqEC21D3RxGSKKuo0eeAN0NNH/fkaa9URwpZizfyTOFi
	 0BUErXdYseZUEy7B12bAKq/1bS/gJQvIfg4dS5/R9M7uewddZTDpow+TTlxIesbs3lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
	b=EY6pGAnRuKm1b82CrxuvmyDZVJcY3RYfuVS6yvuTYSURHuhJirbQilYd/g4xyfHDb5rB
	 HTSgm3YBJTcyJw0BN12tfF/13ZrYrip5vWeg2MiLpq4wyjoGVTQbNGMUEvnStvJOIqQy4
	 VjoING9LA0Lm57ipfWbP8PQIB4e4GIzr10yYdIWZp46+aEKXUTPNeKqvWHj4g8rXPdEXj
	 ALkgnxowUfgE9LsXljkJdpayZbMebV/VCOlj4DrW/cvuVISyxAxWqp+U3j8z1sOuvbAro
	 Ez/awMs9ge7tK76y2cnKS2efwiZD5X5/RW18JrbzKCQgyAczEHqwHaJJWjdTaQOFg3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="FPS/IHv7";
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98554606A329
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 15:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98554606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FPS/IHv7
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d60183f9so3217425c88.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 07:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796915700; x=1797520500; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
        b=FPS/IHv7I5SGbolSCzUWlMeTIeSnwDWagZSO7Ib0MLzwCcUGLQf4MgQ1vsY7n3Ch5Z
         Qtdjfn0ey8XuiVgOBFuUibJsGrtWNzp17V4a0FSgu9H+EGz5fyXoZlXQZV/MVB9o0OQ0
         BGjWjTPHKwVMN5yg7n7WfGAzpeFeEwhAIQFTEHCETgOMpHYZEafPlwAm2QslobszE9AE
         ZfcIJnDRchSA3IG3SI5zvvlIxyWFgZ6FTnxINdHOyOXuiUmtMF7EFrDs+NYLHZUsbgHQ
         qdiuFauipl6nDDnYBT3pL0HWOk0xq4H6I0dg8H82zuXpX5yDKC3ZcoM3aooirAAyeFnw
         V3uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915700; x=1797520500;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
        b=h2rcjr+syMEB3FnznDg3uurof1yS9pQF8dvHMJRXDZpqwrA0IRR5ryqbAUDm86OD5M
         KOpjZGQqcyCAWcM+80htm1zlVkdGEstZeiJ0GpUNjQauTRh+WWvo5R02wEFdjTVzfzRV
         rlH+gcErhPztEuiAUFCuhUvC47K10mVkM8YE9O3Wmf0AYqFhfCXxB/Xjq8QnnCUAP8Pc
         3e/XgZPUnu6njNZ2ljclZ3CU8meaKnNaw36i9WXzUSX9125xWm700ZrpZaDi22hT/nAn
         u4hfxhtZCPKXi935SH2EoVMmOt5LycmvdcfjXcLs8zmhGtWuYpfmy31hD9MeN3nljqq5
         jVcg==
X-Forwarded-Encrypted: i=1; AL+hErHqqfjI++mw7S/bKyZH/3wJjUYMq0099U+h9GpPsDO22V0ZCKIefHkM694eF3uUD58efusuYuN3AHmaNzgB@vger.kernel.org
X-Gm-Message-State: APuU4Z/+ztm73E8GKUyuRg6IN06zM5B6g3ZI2CFAMKgrtcQRK73rfZHL
	WS25entuisUDwVxlxzFSTQyBsPacnURA43AglprOofG+zONT74PdDqWyymvCkWAUHg==
X-Gm-Gg: AZFdTZdGi1EZJ0iynut4Q1KGMrpvmG3uxeGrNJRqQqtv20sPOZY68TQgIh1IGdPBwof
	+a7czSdZcRLPgqL5EmOnEr3eEvHjH4Qr4mpbrosIkPMUKA2BzogswAIO4Z4jkbF8sBQYwwBUO2m
	4eEwwVoPs8NKVGd0HMG2tC0xd0T9cxD7b8dx9WzlGslHdW9AM/M4CO2EQ+TLNxdBkrVY+1o+t89
	IjQi/+Z7k6tTiI7CWrd6aT31CwgaX3nAhJeIGWXkA6ELQRlNs+fF8DP5dpjeFkbkU+/utGeiqCr
	OyejJkJBycrdwvXFJxG2946wO6lV83z4tR2WCoEXei1lolWgLZXqznPyMQ1mRCOpSdB5+0zkBuj
	n5BIjbIepPrVE5szthfPqJRJdm2tVEyFMVzdDlJwtsmRPrmUuzhu8XSD+FXLzp/R+HPrLqbioLf
	4bBQjryCw+nXj+EAiv+S7vHi1vQbHU6qkvPQJa+p+518xfAJjB8N/Oyhyotx5Z81FzMddszOtuA
	3h6DqTIM+nztMdOKhnszxw1TuU/H5k7WgG3By5eyghWELPfmIgrUsgeXzbFRne1FT5SnK7Vz9Yk
	P+41bpDoY4Qm1pvnJIOxmzc4zn0G+zh4cu1MTy4I7lnwWBZj4qoUZm8jtillz3Km9Hsxqg==
X-Received: by 2002:a05:701b:4246:20b0:15d:fb47:4268 with SMTP id a92af1059eb24-1b5fe8a361emr5260446c88.21.1796915699610;
        Thu, 10 Dec 2026 07:14:59 -0800 (PST)
Received: from smtpclient.apple ([76.14.8.147])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66c8ffsm18680157c88.6.2026.12.10.07.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:14:58 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Andy Lutomirski <luto@amacapital.net>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability bounding set for user namespaces)
Date: Thu, 10 Dec 2026 07:14:46 -0800
Message-Id: <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net>
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
Cc: Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org,
 apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>,
 Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>,
 =?utf-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>,
 Linux FS Devel <linux-fsdevel@vger.kernel.org>,
 LSM List <linux-security-module@vger.kernel.org>,
 Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev,
 keyrings@vger.kernel.org,
 "open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
 linux-kselftest@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
In-Reply-To: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
To: Christian Brauner <brauner@kernel.org>
X-Mailer: iPhone Mail (24B156)



> On Dec 10, 2026, at 6:27=E2=80=AFAM, Christian Brauner <brauner@kernel.org=
> wrote:
>=20
> =EF=BB=BFOn Tue, Dec 01, 2026 at 02:38:33PM -0800, Andy Lutomirski wrote:
>> I'm thinking that this isn't a problem (except with LSMs, and I have
>> that covered).  So I actually suggest relaxing the rule so that
>> CLONE_PIDFD_AUTOKILL | CLONE_NEWUSER | CLONE_CLEAR_NNP is also
>> allowed, mostly for consistency.  (I'm less comfortable with it
>> without the CLONE_CLEAR_NNP part because that would bypass LSMs, at
>> least the way I've structured it.)
>>=20
>> What do you think?
>=20
> Yeah, that sounds totally fine. The caller owns the new user namespace.
> Which means they have CAP_KILL over everything. So they can already
> kill(2) whatever autokill would kill.

I feel silly :)  I came up with a far more elaborate argument that the calle=
r could still kill the target, but yours is much more straightforward.  I=E2=
=80=99ll update the comments and such and send it out.

