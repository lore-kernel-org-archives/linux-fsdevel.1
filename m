Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991103;
	b=T6ud4zPbY1pbq9WK+Vxas2vl1Wd2uLsMwmFz4DoA2F6nQ/uAbMuAZYV6z4UD/FTiq6sX
	 LIxRdA+EhD8+jBEvrvvPP64z14C3F1A5Oh1tb8n560lg0dfrXJpp+a7CorsIebf0vzPhB
	 0wUaozapN2w9yjQ8Uh35yCuGNZa87vXMm3KM5ff+VcVDp2iMFWP6HUljNsQ/pxZfZZzw4
	 AMjUmA2idT+wWRe+4Qb0vMt+5ID6a7dQgbIDqY601s0vRRzmmBwC6g8bXbH8UapUX/769
	 Qpo1rFl72Tmmb8AxltUNxepQ+SDLL6hHsBtSfXJXfGb5Wq8c8xQJzr+4TRWMUD4QpzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991103;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=jQjLyiztZTnG7y9K5ADKvLwj7LO+ft9NME8Wfn9Jc5E=;
	b=nm7b7FhAtbpg4f8iN9v2K/5piS0p94H7dwmKWVC3XIxU/In1EIy1p0qWtR0uclXYm2M6
	 LtWSYE6HTtut66AVHJYhusUOjNUUsfBHKkRRCc7P3d6ZgWWYAfxjxzvLYlyDJClHXd7Cg
	 KQfh7J+IkXgp7xEJH0mKu29ClWptsl+YnOJoNqFLSWOzEtLnXh+lWoU+DIw7uYepBXLWx
	 +Q43dSb9farD30cPmUAybkM2ZiL1OzsYiJxTjiywrIqVprzh4bwpZHC+WHSiMJ5evNL3e
	 o6b0iGFzj6wDq4AGst2usQVlWnjoY5Ltx12sF/jliE76XpGtXfkxqXgtCULP26lC+VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BbT5Ru+H;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05475606A69B;
	Fri, 11 Dec 2026 12:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05475606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BbT5Ru+H
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A49CB1476;
	Fri, 11 Dec 2026 04:11:39 -0800 (PST)
Received: from NH27D9T0LF (unknown [10.57.20.66])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 03AFD3F632;
	Fri, 11 Dec 2026 04:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796991102; bh=gQjg2p5L2OSuJg2sWRTrlz/3eqIygEiiwlICvGU3SUg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=BbT5Ru+HWL7PKxOMcjljAhNApwUD5vIAskhDfLuEpZGcdP9OhHmug+wkps+I6Xj5L
	 OKESZhoiO82lH7aY8yCU0jfCok4zyG0dbf50j5HuqaD/P2sPaV9Xx9bHcHoOqSP1KO
	 ZZzueVCWGKcXO5d5XO7+uKNrfLw2YqG3XVuj3p0I=
Date: Fri, 11 Dec 2026 13:11:32 +0100
From: Emanuele Rocca <emanuele.rocca@arm.com>
To: Alexander Mikhalitsyn <alex@amutable.com>
Cc: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] pidfs: Add assertions about historical versions of
 struct pidfd_info
Message-ID: <axvodOfmrIlIPo0u@arm.com>
References: <20261210-pidfd_info-assert-v1-0-ec2389ca24a2@weissschuh.net>
 <0492a03b09ed36e72adf5978df65a41ba47a3682.camel@amutable.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <0492a03b09ed36e72adf5978df65a41ba47a3682.camel@amutable.com>

On 2026-12-11 12:53, Alexander Mikhalitsyn wrote:
> On Thu, 2026-12-10 at 23:28 +0100, Thomas Weiﬂschuh wrote:
> > The compatibility machinery around struct pidfd_info only allow the
> > addition of new fields at the end of the struct. Any changes in the
> > middle of the struct will result in garbage data in the fields after
> > the change.† Currently this is not enforced in code.
> > 
> > The invariant was broken before in commit 701f7f4fbabb ("pidfds: add
> > coredump_code field to pidfd_info"), breaking the supported_mask
> > field.
> > 
> > Add more assertions which will catch such modifications.
> 
> > Signed-off-by: Thomas Weiﬂschuh <linux@weissschuh.net>
> 
> An entire series LGTM, please feel free to add:
> 
> Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Same, please add:

Reviewed-by: Emanuele Rocca <emanuele.rocca@arm.com>
