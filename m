Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632751;
	b=z1wV8tdv7SRHQ8YafKj1Q7qsrDVE4AC6wRxl5uW31/OjfW9jQH2BoPhedSpUNJZVqmkA
	 n4OukNTfhKn4DtO+QySfK8oQNCBv4J5PgSoZdOqBp4Vivc6mA8isalRAo5le5yKIZ3qe4
	 h26UAYykYuMWXS8K2QtuV76xX3HUXoHusOD/dsOIvS+B7EuxYkvFEgTVedRnxy65WXoDu
	 X/gEWELy31/lplvJ9FNgQuJWp9JF/NDIU9kab3ka2IMLvkO2TDrMzuemZUE0en2AQmZu5
	 /bp+e7AGF35FTQLHy3zCR7a+fFLAr9YTthgkww+feM7I+scEXU0pTvivnaGfbsYCT6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632751;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OlHKmHtSvTyU0HX+hFdWT/pj4Xzl86b2l6BY3DBMgug=;
	b=wy1Ebs9YAUhNpPPlvMa9UKAXuMDqJxjHaky95P5ukqHmhJPYbHDfDPuZ40t1PlAlJduD
	 FtytnCmori2nJxEoljIig8o6SgyfEe6Uijnn3oXoYwuzve5hZtYFBR93ph0ampkDnCPR7
	 TGtmIvljQ3Z4sb5NxSGJJTAac0C1axS50Dmd7DPza3er8eSPjNwrqQGsBX1X9N3GwC1Tf
	 1i54v2+iDKFw1qtlIBGSeGnvjifNwLoiey6egFVv7Y0f4exoJbUttGBX4DTNvUDPOGw1r
	 JiNMskd+xJDgxZtYurzhEkQaJ2Q+Lqk56HFFNbVUyL/x29zE+JHt30KY6L4QSJ92U/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTbbNdd7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 516FC606A32D;
	Fri, 18 Dec 2026 22:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTbbNdd7
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6FF191F000D9;
	Fri, 18 Dec 2026 22:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797632751;
	bh=OlHKmHtSvTyU0HX+hFdWT/pj4Xzl86b2l6BY3DBMgug=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FTbbNdd7z4Um5h8co2nqbc1D7lDMOLP2KHE8vcEDX3QXgiv9TODizp55RK5KQaKfZ
	 OLFK4/f41FTrd9GNvMke794ZDZRmH7MyFubeZaYag38G0dkawx3Yi0g8R51inuPW+V
	 rb1q0w7QaEyPIqbpjhceg7vFdf4HQFh6lHk40kTMyVMvWW+YolOs/dnbmRKXEkubut
	 +oB7puNW93X6liT3Smj/jZ5HvlzHenzFrIvGdwWV+Asmr7uqe5BP2BWerQoY69ZBvB
	 YgJVnEVm2p26X5PMi868PDsIFU14P/v8KkToNSqFQESSB10y/YRxK+mE1xKcTYYxGC
	 KQvXMc+rMDOzQ==
Date: Sat, 19 Dec 2026 00:25:47 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Andy Lutomirski <luto@kernel.org>, linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, Andrei Vagin <avagin@gmail.com>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Dmitry Safonov <0x7f454c46@gmail.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH RESEND] vdso/timens: Publish frozen offsets after vvar
 initialization
Message-ID: <ayWy63Oa4UBPaiEF@kernel.org>
References: <20261209221145.1259129-1-jarkko@kernel.org>
 <87a4m2esmi.ffs@fw13>
 <ayUjHS8ujCkTj1tO@kernel.org>
 <877bh6dytw.ffs@fw13>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <877bh6dytw.ffs@fw13>

On Fri, Dec 18, 2026 at 11:10:51PM +0100, Thomas Gleixner wrote:
> On Fri, Dec 18 2026 at 14:12, Jarkko Sakkinen wrote:
> > On Fri, Dec 18, 2026 at 12:27:17PM +0100, Thomas Gleixner wrote:
> >> timens_set_vvar_page() is only invoked by timens_commit().
> >> 
> >> timens_commit() is invoked from three places:
> >> 
> >>    1) clone() -> copy_namespaces() -> timens_on_fork()
> >> 
> >>       If and only if the new task is not sharing the VM of the process
> >>       which creates it. The new task is not live yet.
> >> 
> >>    2) exec() -> exec_task_namespaces() -> timens_on_fork()
> >> 
> >>       If the exec()'ing task gets a new name space. That task is single
> >>       threaded.
> >> 
> >>    3) sys_setns() -> commit_nsset()
> >> 
> >>       If and only if the validity check in sys_setns() succeeded.
> >> 
> >>          sys_setns() -> validate_ns() -> ns->install()
> >> 
> >>       timens_install()
> >>          if (!current_is_single_threaded())
> >>          	return -EUSERS;
> >> 
> >> So where exactly is the concurrency to protect against?
> >
> > I'll try to explain this better, while not claiming it is correct
> > conclusion.
> >
> > I.e., two threads calling setns() on the same timens via
> > /proc/<pid>/ns/time_for_children. Both pass current_is_single_threaded(),
> > and one sees frozen_offsets before the other has finished initializing
> > the vvar_page.
> 
> I see what you mean. That code is confusing as hell...
> 
> Can you please elaborate in the change log what's the actual concurrency
> problem there?

Sure, I'll do that.

> 
> Thanks,
> 
>         tglx

Thanks for the feedback.

Br, Jarkko
