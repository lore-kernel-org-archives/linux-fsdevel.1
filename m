Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798036834;
	b=1duGsfq/AvH3Z4OvzOS/nTzELL/FgOvlVExcpBIZuojFdEiW5U4yHzoXw527LUCGaHEv
	 S/ftS8wGYan/hgffNPTPd9nRwzxiED9jsGvbKXtGNq4Ixijt3dM2A3w2UNnEHHjlxyBAm
	 1Ux4IlZZ/jQ+oGYjP91c7aOvkPrwofBlGw5H2CG19ifBYSuK33nUmHBXg2nplY04VdUYR
	 zgDDRZLaDkDf2OnhfLDMBBmG7fTPT3T20O52Yjh80/kIru2fHGm7VPH3FDu8Jxag+RHi7
	 v3KDp33GxGuR+cWn6m9pFPSstEeYjoAgmvokKlPq8oSPXIHjMI/zpYUMc5oVI5BMk9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ngk4ggXIS1WTb2+6YoG+y8QGsmEvFJ6W9RcyizIIJi8=;
	b=0ZjO89RoiujfA40NbqxTdRaq5tUQda5Fr0rKiNZcLt49PpwBMDtwj/Pb70BZ7e4frarV
	 pYbdR8fkarWuFRsHL97wOnE7wz90Aqf0Fv8gT0xk+gIOmx8r+GJP1gsACsW0mbwKxN29k
	 5awYOsHKk5SuHUEqY5ckgu4Ph1A+uQmRIRKe0ifRmS+aGlj75XNcEWlWsViYtrxgYBI0G
	 38ma0edssATa/SEsJyW5mZukw+vQZsJGWaSptfhajXz4/aGGM8YKBZ0/PJzZkI77jIICE
	 4LugR8tX0QXgcpsEXzuVYCYNcBX+fSSIEo+GCO29RsotLjB8S8CtnW1I8dzlzX+Y2Pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A/LOxk3k";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55262606A31F
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 14:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55262606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A/LOxk3k
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f596345d15so10664605ad.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 06:40:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798036834; cv=none;
        d=google.com; s=arc-20260327;
        b=Q04i4UlQRJ+15H7tk6JbU7QkpwGsS/hWeQOwqYk6nmESrQ0TbPurnjktLn6F4HKUTe
         fXUUt63cxO6Ft8Db4kZQF331Aj5LotAoh7QDfB7B7MlVq7RqH1c168nC2c0SgVab0Nqg
         Id8VwVQJKeL/fYF4TLzQzHhfu7L57AZsiWh1+tHoJRAkZAMxQybUSd9T6vQ8yBVrvT09
         DT7uD3pmIFVFEqO7BMG69tR/FIj3ka6399wSfFntjVw8UErxlsFkcVO/mt1QEWKWxC0S
         2wt3ZCLuCHmdtu1/NuLsWDHNIMUBp4JJl7htEueWnAFID5/zRahDE9inS4zXVRxVUXIP
         Roqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ngk4ggXIS1WTb2+6YoG+y8QGsmEvFJ6W9RcyizIIJi8=;
        fh=9Url8wRvvKS5ekRRcQzMENiL5U74jCSzQaLlf+3JUSE=;
        b=e5CNqIPgSnu3OSTB0Pio2ROgkWd646FmrJM/mkrrOuRGw9yrBxYA/7/LHwBMLP+Ge9
         ucEhzM4zqWlQDENFnMzUOCHt/r98rrI1VK/Acz8zjqBpU3EjSRqUMhngx3W9HTJq8q+i
         y+oqdHyXn8a5CUve1Wmmnn6kijFrYWBf6Tbk5dVMssTaDLFQcKFVAzjFAKdWUwV5EPom
         95319E4DUCz0VO+9qnoDTDHtsto7JU550+MpBtVeyM7GOXJ3o6MLfGV7nMgc8ZDHkXp4
         9rspsMxID07w/QVxieU/epAArsXkCTcb09dDrlfbeTtL37jJ/fj8kL0xIf6YYYXS/YBW
         3B4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798036834; x=1798641634; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ngk4ggXIS1WTb2+6YoG+y8QGsmEvFJ6W9RcyizIIJi8=;
        b=A/LOxk3kqRudEcw9jqQHPTSVvpgYjSoWC7UBUWXYaT6zq+APbq5+nRIZ2ZYgyMT71S
         YjYHZ1o/XyAaKoinpmOBAZv8KXWnS2/dGhrtqYbpzeRBngUeJvAnsiUQBRiS00tYwaJE
         Adu2I1NxN2hR/qtGj6PDP3xMZguBGq62lBPvAknHWO1uFNnYbw+fkcqgDwp+RYuo33pA
         aRLRwhDgCG4cn7ta+jMJBfCwk8AYbGMOZFtFnajQMQAyOjZ8o7kObTy+qZI3pWbiNO0g
         vDJsQfrf73GeG/UcGzk/Ghl4neWCqwjHSJ9hXkUoagiIE1uNVZfLUlPuPjg3HV0AWUYC
         JG+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798036834; x=1798641634;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ngk4ggXIS1WTb2+6YoG+y8QGsmEvFJ6W9RcyizIIJi8=;
        b=m9IzLrLcuaYyLXB3X4ewe0ZCRcd1FaqwPo2qenPyZ2a56KHcThnzu6DdZXiIfE6Xsg
         7LxhlzTYYSegEIViN/C24fbkAhRretqtTjlWzsLmOZbTv8sOskTnGiJlUg8z6YSkWN/o
         A1sVF8k7rAnxE+EJ7H3PA4Y1VnfW/sb1P1pcellHEv3Ty0U+LSZoSdOp7M34SEoZEvTh
         93ps4qrkgdseEAuy4taW5wCbjSVC9r0e+yMpaikMHDmWzD0+zHlMPV/2/LORa5eWW3SO
         mzBDhMSBiIXS4Vn0l4tJBheAYxZQ43hiNMk95GTTEnLz2QVSNNtQOHtl0224AsFRUuLU
         iKKQ==
X-Forwarded-Encrypted: i=1; AL+hErF6UTJvjbBZ/a8PiHh7OFCsfYLh8TyzoQU+SO2rBr/f+FWskaoLLyrWaHwCNx5R2xacAZkOnGgqeQoquRci@vger.kernel.org
X-Gm-Message-State: AB4q+uE9OSHt00SULQGIH8FLgWQFGAW7EkV0+E7o88D/DmwvUOCtCz9T
	oc806/6evy7dEvKnr5ZvO4aQKtpOU6Mx8P5TfZPFBuQt3+YRDTUKUYJNbkBT62TdLt8QuSGB0BX
	GLGSAQecAuXFrXmpx4Mk9eDORXG8i6Ng=
X-Gm-Gg: AZFdTZcH8R8oHsbj/aatIxl9sBc/2FKUI4Aw8bApJpGppsff9TfLu/Y2JhCNISXfx3E
	cybleFBFjvPpaOKUBfscTf96ub0NRBNf6G8VhxSfK7uTwc/qzm7ztutCznY+wijNsCLqsCat1G4
	SdZ7jXGXPDmLdiYbjJwS5/htjmn6HG3XLwglA8Nt3z+oBc2xX9BjwetJPt5DIXf2hEioEa5e4i+
	I+kWut9oRo2aXon1EI19gVynfduA318ratc6RfjnA+4t6lcO3c6gb1/XIXXLP5LWo5YtbRXi9B5
	KpNYLoz3C80eLDSc/Osh6aHjRWqoeJoKE/9YGNaHxmw48pbwkoUHuq1zL1JeT7Q2QrnUW32v1M+
	hCsAKZzH9bJiJF8sOZjepPyHakKPZBZIKbf9j10ZGkVuFjQGRj/IZBQ2ESr1w/ZOMHbNEN/qyto
	l2d7bhuLBS93g+tg4QU3jrJFqzY6iLjNP9bB3hlYk=
X-Received: by 2002:a17:902:db04:b0:2f7:2ec8:a778 with SMTP id
 d9443c01a7336-2f7722e78cemr52383285ad.17.1798036833590; Wed, 23 Dec 2026
 06:40:33 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222145312.54636-1-soovwv@gmail.com> <f86abe388df8b1c260e6c9b21f120416bd1735e0.camel@amutable.com>
In-Reply-To: <f86abe388df8b1c260e6c9b21f120416bd1735e0.camel@amutable.com>
From: soovwv <soovwv@gmail.com>
Date: Wed, 23 Dec 2026 23:40:20 +0900
X-Gm-Features: Aa3M54pO8RBbdXj_1q76hrl398bTVmbCYeQ0Fxx1kdoJHdqCdVLZzmR7nznY-f8
Message-ID: <CAHt6fQNAdLg1vewGw5oZ3n1EpS6ZYKN_L5=bFnZ_-J=hdDKxZQ@mail.gmail.com>
Subject: Re: [PATCH] nsproxy: restrict setns() via pidfd to the caller's pid namespace
To: Alexander Mikhalitsyn <alex@amutable.com>
Cc: Christian Brauner <brauner@kernel.org>, Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thank you for looking at the patch and for explaining the problem with
it. You are right about the capabilities: the owner of a user namespace
has them there, and that is how it is meant to work.

> Imagine somebody privileged but sitting in non-initial pid namespace and
> holding nsfd fd. With your change it is now blocked.

I see your concern, and I should have mentioned it in the changelog. As
far as I can tell, an nsfs fd would still work, because it does not go
through validate_nsset(). But a privileged caller holding a pidfd for a
target that is not visible in its pid namespace would be blocked, as you
say. I do not know of a program that relies on that, but I have not
surveyed userspace.

May I ask one thing, to understand the design better? ee8323fdc827 and
0a5864ad213c return -EREMOTE to such a caller for the namespace ioctls
and pidfd_getfd(). The pidfd_getfd() submission left setns() alone
because it requires CAP_SYS_ADMIN over the namespaces being joined. Are
the existing checks considered enough for setns(), or should the same
rule apply there in some form? I would be glad to hear any views on
this.

Best regards,
GeunSoo Son
