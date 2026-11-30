Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051407;
	b=2aA5PG1HaEk8Pf783aY60K7PlWirm8OJCe4nYGY1aUqfqvdxJ8FcRBPfbFLmXNFdaOGe
	 SiNZ3f9u0tbkNKQxVcszpCyAL2HYqL47Mo2oP460BnvonLbe8S3OUhl7x600QcKV8com5
	 2xOa/v3xkMjeaL3SaequV+po8Y1KjoEAyPTM7VoK10r0G8K+AXwBhiCO7Qu1DU76phkOr
	 mFqRffoGOgtWTp65VBflDht7LJSQdSZnrShYMs4s2ZEKgbQzRZGfXeblkwk3fIXA/CEgu
	 VRaAo3BUN4JjxD8fidW/2m+0lqu2++5L2BcpTVduRXBW3u13DThH0MbJ6rsR74KXDfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051407;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=V/QsYSzuA8u3KXTcqu0K2C/GBj3OgQpQEeeqytTYL1Y=;
	b=cMeXRC20IJuuZPUuaT7uDpqwPklNlSS1BI8QEeG7KRQH9dE+5b9cpBKP0NQv8POqzCyd
	 M/pWq8FX9Xl0XSsN62QRClzQSz2v1pA8xhBHGD9Nau+q74gPixG3lokR6pFr6Dvn9daoK
	 3a4d5MuZnzNiHTzLBZUgOFGPu/b9uKwbHT+m4l82u5cz/wLWn3LNeScJM1HR2kuK1D7IV
	 AR0fp2dSISjQlIKlSRakWtQbEgX2LjCcXOjvpMVieRfoLAX5SYwWGvoxA57oPURcUgmmu
	 pE9M2xGo7g0norGjBotoPqKY4QBVgzR+ATrz4SZeE1vAAhKNvpPn8Wh3XhSqPW4HSlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lusHr9HV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F13B606A31C;
	Mon, 30 Nov 2026 15:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lusHr9HV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAAE01F00896;
	Mon, 30 Nov 2026 15:10:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051406;
	bh=V/QsYSzuA8u3KXTcqu0K2C/GBj3OgQpQEeeqytTYL1Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lusHr9HVq9/NOM+tIIjWo3AKQV+xfPSj1WAFlneagDecoDbN3T3WLasWnlK/tNOrt
	 DBDktSSnHnvU8mL1L0c6rUEZSa9RG2GO+SKaRz2R8JFewYU5Tk50WH/AVIxLDeIae4
	 kayy/fb2PiGbeG7/EQT7VL7aknN3w2hBWKz17L2sfbM58oTBGs7EpMJifhdDGzqReV
	 kCdbiBwL3Y/1Potr/fhhvnfi4ckgBFHXLiw0TrZ1WZ+7IcxUNhoFwn8Wni9byu4lAG
	 64LigVm7eiS/XLBbZz1fhyyLQ1XBi1DT63bvF5FG5PEQVvXN7k6NWB5PXoHV3P0Avq
	 2m1X0sgY22+LA==
Date: Mon, 30 Nov 2026 16:10:00 +0100
From: Christian Brauner <brauner@kernel.org>
To: Jori Koolstra <jkoolstra@xs4all.nl>, NeilBrown <neil@brown.name>, 
	NeilBrown <neilb@ownmail.net>
Cc: Askar Safin <safinaskar@gmail.com>, amir73il@gmail.com, 
	cyphar@cyphar.com, gregkh@linuxfoundation.org, jack@suse.cz, jlayton@kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, shakeel.butt@linux.dev, 
	tj@kernel.org, viro@zeniv.linux.org.uk
Subject: Re: [PATCH v8 07/12] vfs: short-circuit MAY_WRITE access for
 O_DIRECTORY opens
Message-ID: <20261130-sehnsucht-telefon-packpapier-47666eef34e7@brauner>
References: <20261024213539.1307600-8-jkoolstra@xs4all.nl>
 <20261125062146.940336-1-safinaskar@gmail.com>
 <1709003566.2632299.1795599064030@kpc.webmail.kpnmail.nl>
 <179559977412.1728055.14071803405199089608@noble.neil.brown.name>
 <1119017860.2578021.1795602566314@kpc.webmail.kpnmail.nl>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <1119017860.2578021.1795602566314@kpc.webmail.kpnmail.nl>

On Wed, Nov 25, 2026 at 11:29:26AM +0100, Jori Koolstra wrote:
> This is best probably. The counter is that I wanted to change errnos as little
> as possible. Now you get at least something that could already happen when
> you did a normal open(O_DIRECTORY). Were this designed from the start -EINVAL
> is obviously what is needed here.
> 
> I dunno, not sure what other people think.

EINVAL is fine with me. It's an invalid flag combination after allafter
all. I'll fold that in and update the selftest.
