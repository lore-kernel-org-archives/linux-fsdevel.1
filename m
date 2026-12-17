Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480374;
	b=SD+gBpb5n7slYuTaw6lajXEr5QuPZ6GnBJ+jJyFA4yGdTNufN49I02GURlSGxMNZ35/F
	 qO5XVbOF91RWhXqt0TWLvRcAAfJMQpkilwMvoVf34BfqbxNDx7kazyJtyfE/Do+dBPLi4
	 mpHOQ04cAzwkOVhQrtzv2vaiJVQEOSEHCsaUL1AUNG8mjKKFoov8HH0H/hMTz9XrnInhW
	 hVlOTqJZ2//+rYI5Mj5gvlus41irEvPQAYD4HvDs1Pza25Bwm6KJ7FCyMHRHOsBFuM705
	 diG0oFHokDbXcWRgvIDrg3Ro1HrrDvObbYksq1V6NSsxsACLgcV8XZe8PjDRyhI3h+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480374;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wZA2PNTUESPC4806JNHbAf1XPu58UIUaiuVMCXGG1vA=;
	b=hJYm4JLnwBUTCvTasYH5t59yHFwcSKwoMarpQpd8nzxB42+97XSYrRZ7tGbkSNmD9W1A
	 tnI806sniXHzXsf2HPxg12gOpymuA9lKKo5CKM+WmiJTAy2/kHeT3K0vHhGCjcAVaSDRs
	 8242mRWypNwhyIP0qI7CLVnZbgVEOWVaDMII32FO/0Z3nqPVdPESvyEFK5s01p6Lnh2Kz
	 XjihHypUnsqG3uvaW3Sozp3DJZNML7YUeJxxPj+PyAmbo8Te518s55wI09SoI4PFnEN/S
	 mXpQ4nC24yxBwuWfjzHLZmZsEvGPIe/9msJtiBYi7a+gReNnz52m5wkzPSKTyXP6ibw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePmyRODV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBD4606A320
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 04:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePmyRODV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B47071F00936;
	Thu, 17 Dec 2026 04:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797480373;
	bh=wZA2PNTUESPC4806JNHbAf1XPu58UIUaiuVMCXGG1vA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ePmyRODV1iBToUezqe2sEQ3MDLTRX+ymY0AOO0R+OqGS31Llpif2yN8XvtYv8CkmL
	 YTNb+NZVGYNUHGvN9KqweKmNGJu+mru8/l+l2w/bUUxkKT1mdLC8EAhAdGhnkH3h15
	 /NvUrBCjtT0VCVXr7ICHvIVYMvokmQNv+Ll3lmn7HNukDuWr7j+12q02bNxgx4ktcl
	 M9hA7KqlJLVPEYFvt43V8+UMJxAAJpxu8v0vRdkFkZMpDrS3YmL+9+TPioYZuZyPXd
	 9zsb6MOiaj699/zkOEjvSPe0rsnf7ThKyjAwaDw1etsCUD8/he2zBNpjAlRv3ba5fh
	 3TLIcgHEXavtw==
Date: Wed, 16 Dec 2026 20:06:13 -0800
From: Kees Cook <kees@kernel.org>
To: Josef Bacik <josef@toxicpanda.com>
Cc: linux-mm@kvack.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 0/2] binfmt_elf: don't ignore a failed unmap while
 loading an image
Message-ID: <20261217040609.30c1ce-kees@kernel.org>
References: <20261030-b4-binfmt-elf-trim-v1-0-dbd8683bccf9@toxicpanda.com>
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
In-Reply-To: <20261030-b4-binfmt-elf-trim-v1-0-dbd8683bccf9@toxicpanda.com>

On Fri, Oct 30, 2026 at 02:46:03PM +0000, Josef Bacik wrote:
> I tested the first one with a loop that fails each allocation inside
> execve() in turn and compares the layout of the new image.  Thanks,

Thanks, and sorry for the delay! I did the same with fail-nth on v7.4-rc2:
a static PIE with 2 MiB aligned segments came up with parts of the image
mapped outside its segments 3 times in 3000 execs, and never with your
patches, where those execs are correctly killed instead.

I'll add a Fixes tag for 3545deff0ec7a ("binfmt_elf: Honor PT_LOAD
alignment for static PIE") to the second patch, and Cc stable on both.

-Kees

-- 
Kees Cook
