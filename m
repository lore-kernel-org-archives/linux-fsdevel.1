Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111312;
	b=KZigQ5vzHXO44Td4YleT49LZ9CBCTRXe0HMzyABoxyOtnx6dMebyyA5prh4L5NvIj69Y
	 dJi5SrRaQazm2IRJO1zh8cdwPDviKVnpYIhrIzxsyIq3hZrd6nU+t2AToQ1ZQ9g5uXTtM
	 GJeKtg1k1gvaX8TTCLH6MNDOpX+W2qXEihFrZntOYgWJSNYfccoi4XZ03Jrak74tb1c1+
	 jLdaotIHmD6aAjq93T2SfNEvfvogcGfn1t8fofyykXriuw6H0Uj/F9jO2ZdN60c1LYQLn
	 7PPQHEsFkMHB1B/8tw4CA2pvce9moVVBRPjX9A05MKXOgmwLeodqoDtZprogyLCVhzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111312;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fkx/wz/8qyNRJ1wDT2QjrHTshX2mJLpOq702APsRW8Y=;
	b=yKdM1D8sIFTlQaliWUDrRyn8zprwFHRJM8pw/h2yS2XCqBpkGO+uEsfxaO27WbsDE+RN
	 rqkZMBrtbuCD+5rLQTQCejG7+S1As4QXWhUwoovvaPPyj0OuveJ38+MQ1WTqdT7Nbrtwd
	 dDbco28rqiqbdzfWfnRvbVmHzNpyEGgqVHBFiFi5w28OfyUhyYc3m7Km3AJLNlngFb+dI
	 v3LZCaKZMVBuBC6WZln4AUeu8IMQ4tu/qA/41mTTv7HXbLvhM+8wf0t9wNsBKiwyFQ8PZ
	 9ieCSjioNURQEX5iN+AfM4nvHrrWnuV/KU2XwvYuSl3lOxzxbrnFFBFyLVODX4JgNMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcGOea4W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 97056606A31A;
	Sat, 12 Dec 2026 21:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcGOea4W
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 995D11F00936;
	Sat, 12 Dec 2026 21:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797111312;
	bh=fkx/wz/8qyNRJ1wDT2QjrHTshX2mJLpOq702APsRW8Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XcGOea4Wm+hJlKwakqBFBF9orxo6xQkxGWm93MUuexS9YtKPAYI390iBQGGJWGacy
	 aQ3aHpiROlSf8c/gaezRw/gCYVU2nAodliDzXbGO1YrYg3T9gaDaIt9VL1SJhhmbi3
	 gsJldRv/MSigXTD7NH+MnrAIbIh8KXojCGQu/njng9CVFgZCDS6E9Zga7VW2En7Tnz
	 C4eyyX86cMlNTIUG13S39EgmgL8uTGkbhmR4KWcDjq1je0445d28gVtsEZPqlHNblh
	 Yx2ZUY0qaAUBfR5gdADilTP7JCm0aNHqga57w4dB+urPFLlK7n4dKpxokVi/VXaiNh
	 Se7ED/QHe3cEA==
Date: Sat, 12 Dec 2026 23:32:24 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Dmitry Safonov <0x7f454c46@gmail.com>
Cc: linux-kernel@vger.kernel.org, Andy Lutomirski <luto@kernel.org>,
	linux-fsdevel@vger.kernel.org, Andrei Vagin <avagin@gmail.com>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH RESEND] vdso/timens: Publish frozen offsets after vvar
 initialization
Message-ID: <ax29aN2AYwpV0-Cp@kernel.org>
References: <20261209221145.1259129-1-jarkko@kernel.org>
 <CAJwJo6YVnuhgxevCZ9zZJOKf2vs7xkCw2Mx0Q2FMnkZ2UzQ1uA@mail.gmail.com>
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
In-Reply-To: <CAJwJo6YVnuhgxevCZ9zZJOKf2vs7xkCw2Mx0Q2FMnkZ2UzQ1uA@mail.gmail.com>

On Sat, Dec 12, 2026 at 09:29:14PM +0000, Dmitry Safonov wrote:
> On Wed, 9 Dec 2026 at 22:11, Jarkko Sakkinen <jarkko@kernel.org> wrote:
> >
> > Concurrent time threads can see frozen_offsets before vvar_page is
> > published. Synchronize the froze_offset update with smp_load_acquire()
> > and smp_store_release().
> >
> > Cc: Andrei Vagin <avagin@gmail.com>
> > Cc: Andy Lutomirski <luto@kernel.org>
> > Cc: Anna-Maria Behnsen <anna-maria@linutronix.de>
> > Cc: Dmitry Safonov <0x7f454c46@gmail.com>
> > Cc: Frederic Weisbecker <frederic@kernel.org>
> > Cc: Thomas Gleixner <tglx@kernel.org>
> > Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>
> > Cc: stable@vger.kernel.org # v5.10+
> > Fixes: afaa7b5ac7c8 ("time: Allocate per-timens vvar page")
> > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> 
> acquire/release seem optional to me as it's covered by mutex (yet nice
> for static analysis, so why no).
> Yet, moving frozen_offsets assignment to the end of
> timens_set_vvar_page() seems of more importance to me as it in theory
> prevents observing partly initialised time namespace.
> 
> Reviewed-by: Dmitry Safonov <0x7f454c46@gmail.com>

This was within the threshold whether this makes sense or not, and thus
de-emphasized but thanks for the further explanation/confirmation. Not
sure tho, doees the fixes-tag make sense or should this be just foward
patch.

Br, Jarkko
