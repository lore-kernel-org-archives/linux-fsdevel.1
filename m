Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832905;
	b=WzpZ4XOPxrhI5/DP6XVsZrHdMMmBEJkybU7FibjJjCGVWMn21IJO/bHD1yFhudpV+vA4
	 D0AwBBKy2rY9Z2w3n3V/ga8sDx7iUQDyIMgVS7myFxo1oQxyonLVNg6V+fUGwxKpRm+o+
	 Ec/bZYBxEIzIAHwblkiWMPbKXe4SYdY31KpwYibtICemmebcJTobBymMeNbaI/gq9WOYD
	 z5l2459Q0Uc5BxKAr4Y7zPTzIupfOFz6Wpvz5EPhhhH/icHXXTUudY2DteQF6fzA09QVB
	 JzUhM39O8+tnBYUI24LmuiTBTMnfp4ILoK/QRC/k19WUtBGCI1OfxYKfjnBaf1nmf/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+YxE9bMaDZ68B6nlzaNkEOc/nWHtHcxM0tCvjH5TeTQ=;
	b=RbaO05kl5rJbWV2GRtYCVFhc8oj/p1KHrzlfsUW7YShuLS/oeWAvmR0Uldgb2h4Xh5rR
	 ClhXVoOwdbRW/vbyJ0V0xUSx1VhYGnNJzXEa1zuXHmhPvzWvP+Xeh67/VjwcYkNiCTjtE
	 0Z5gT5uFC74CtWgP/U6V2fMvb5/LKj+vxSPQ44dM1ay9swDBrAbJnmBJ92cOtzysph96U
	 hl2HCb+gUrwoGbhvMdOFRSNm8JM2y3pscvRpS5PNaXh8iIz4wxH3rorFhLSU87+4Skbt/
	 GeBvz4+wDNHgV3BoIpCAuYxK3RmVtrWJuY8oDbvXyjS2I/gVu/EmACorbACi/v9OM0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=NBYq3hJ+;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D0DC606A32F
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 16:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D0DC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=NBYq3hJ+
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5273da69b9so160916966b.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 08:15:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796832903; x=1797437703; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+YxE9bMaDZ68B6nlzaNkEOc/nWHtHcxM0tCvjH5TeTQ=;
        b=NBYq3hJ+X0edEjfHqu19qfDumG3Aqi/gYT8QX5sMv1046Jby6MKVCLywpLj3PyfHv6
         8TVoQyCX6JM44l9ZmqMBTfMpeJ6/lUaJzYJZIDYQ7QB2hYCZyEQSRV9aac8e2/cUGa78
         MfJZwIV+z/JuBYkFPrvTbs/CzVWTwsvVeMg8s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832903; x=1797437703;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+YxE9bMaDZ68B6nlzaNkEOc/nWHtHcxM0tCvjH5TeTQ=;
        b=B+4CsduWEAbbQweFTWriwe7GvOzrw9iG8WWX/qoakGSJdjWHcd6MSR19BlesjZkALa
         uCejh011rGDK0Gx7qA0LMTIPhioTNEMzq6iCelbh1GI9OHL0XmteaF3poUZxmcIV+SnZ
         EIphabYIZefjuy7NZUqoUFWn8vYfriFpRHMOdWgaG1396/NfAXtDAQZl9xFUDUYc4kPp
         7D39Ta/g/Pp+6sObhy3+vItVxzuVM/EvJWR+mOD+yHNcZ6j9f+cAlsauYt2gLoduWAOW
         cFJWiw4rMhr4Uap5wMg2CKl3OWq7qb8CchE2Mfe8D3zH6rKtagC3rPdOFOecgN3rOWaZ
         uhxg==
X-Forwarded-Encrypted: i=1; AL+hErHKCb76YN1pch0/M8LDCIDcze1RJ4ONK+LpDKFJlRHD1rE4OVGHzJGtaFFkk7U1XhsWZmiAuteBvEVFBr7A@vger.kernel.org
X-Gm-Message-State: AB4q+uHfdxZJ2XdNliSIgpUM4qzadHqOWrZybHbkEmlO953zwn1/T3YX
	mD+lBednj5G/o4UMroR+aO6dPQLgdJgtniOzDvgciw1pXSiiY6dTmaCqnJJKB/eK6iXo9uO46Pj
	kwrkx+SY=
X-Gm-Gg: AZFdTZdCiTcYGbylBdRCGh3ttFd/sQekgXiub5/vJtb+B819wMBIvJbt04i6uUeK24V
	kF/Fm/RCWFL1XlTwsxVhFa/fP0+/3r7yP/csYhQB38pf8dqwz0vmJEjzb5SQELAf2dgiduOtWS6
	JjMi2l6rOKNPg6EqWmjst22xHaNFKbeBEdfq2q0LT2FmG/1YB7IweGvoWW1CCyPcVXEB79bYNdQ
	9YXq4GqgaUP1Sy5Uz0ofNzuUBL6/99TyF+H0Rq99McnMmcW0TTSX7e++iC23YhyPiweG2O+drp1
	M2+WBGRrXCn7RAkvT4yaq2soYIj7EcYABU8R4aURKDnUUXgOUSV/EAa3On8WdIloW7lz1Zud/xh
	JItrNunEARQ2TPppjaoajokkFqMG2RrB0JbhXyaV6cbRtsYleF+zq9QebV9w6YIo5cYQcZfYZTG
	hedOfXmX3yPfCTpdxaqYa9Kze5fJrRsTMwVN6Fbu3GYf45fXaANvWsZr6+bVlP+USNL1Y+lcD3Y
	w9x1ujGpL35Z3/vQ7HT9QaAhwKHsPzDrXJtJBegH9Fq0vij1tjSlySbxUD7k8VqrXconxpRDhnm
	g1URVWXjZtJH9TYxuDfL8EQ4Fv4/36pXlwKrnrZsBZr9OIsmcGKz1muuGpP/DJ8w810PnjrsyU4
	/pg==
X-Received: by 2002:a17:906:38c8:b0:c52:504c:bd7 with SMTP id a640c23a62f3a-c559666ddacmr203823566b.26.1796832902539;
        Wed, 09 Dec 2026 08:15:02 -0800 (PST)
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com. [209.85.208.45])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9863bsm91360766b.82.2026.12.09.08.15.02
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:15:02 -0800 (PST)
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so1359710a12.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 08:15:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF7k64HLlG0PFWM5OXE0xW4MfCiGS9vH2RNbg2Ne94nMK8F9l2LvVQsLv5Zw7iR9x3GGXa8dOr5Hazzn7DR@vger.kernel.org
X-Received: by 2002:a05:6402:ccd6:b0:6ba:a614:2fa9 with SMTP id
 4fb4d7f45d1cf-6be65f65673mr1408120a12.24.1796832901912; Wed, 09 Dec 2026
 08:15:01 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org>
 <20261209-verzogen-bewandern-umstand-ac0fb6dfe361@brauner>
 <CAHk-=why5u8jUX_wRKTu6hFsbScC=gBaM92ZeZOoQ_FNkmAo5w@mail.gmail.com> <20261209-haftbar-rezitieren-zeitdokument-a04be71f339e@brauner>
In-Reply-To: <20261209-haftbar-rezitieren-zeitdokument-a04be71f339e@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 9 Dec 2026 08:14:45 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgny=0YHw5=ptM1=9V3jVTG4Spm9bcpgUy-017jdwnx9g@mail.gmail.com>
X-Gm-Features: Aa3M54pEJVmfnQpzvCFy23t-Nl_7iItR3H_5w5IYETBYU7iCkRXEa6KuHlVCsn8
Message-ID: <CAHk-=wgny=0YHw5=ptM1=9V3jVTG4Spm9bcpgUy-017jdwnx9g@mail.gmail.com>
Subject: Re: [PATCH] readdir: use a kernel buffer for getdents64 callbacks
To: Christian Brauner <brauner@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel <linux-fsdevel@vger.kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 at 08:02, Christian Brauner <brauner@kernel.org> wrote:
>
>
> > I'm appending the whole thing here so you can just take what you want
> > from this.
>
> because I thought you wanted to do this yourself. Is that the case or do
> you want me to go off based on your feedback? Both are fine with me ofc.

I really did mine as a test, so I'm not particularly attached to it.

I like how it turned out and I think it's worth doing. I didn't mind
*your* version either, except for the fact that I reacted to how you
had made that separate optimization and then just not gone far enough,
in my opinion.

(I do also worry a bit about the 32k allocation - which you seem to do
unconditionally even if the user didn't ask for that much. No, it's
not a problem on modern machines. But 32kB is actually big enough that
at least historically, it was really easy to have enough memory
fragmentation that it just couldn't be allocated easily. On my current
machine? Not an issue. I've got 32GB of memory *free* right now)

               Linus
