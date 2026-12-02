Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201933;
	b=4B1+CQMCwJgR06HWbakOF8poGpyDQsU8Wj7vN18QKXhNo/9FpYSs13XJrcFi9UWZILFX
	 2fxAhasPuhSjsJC8ynZBRi5rjK4RnituBg+dtoH6T3b7zfCvEr8CcUwaMziOU8PWiQGta
	 aDG3Jjd5xJdBsujY/3eMd0MD78WQ/22NzKdrO6Pg3TxBw4RzDEUIIPMYVu3AO0tkZT7Xc
	 WrUlFUDCkP/NhlDukEKLpBK1eL3DJtFx7kA5N7whOvgH8VLa1XudfO5fxOZgDM/gj6dmz
	 ebAZ04F/FgJvIpiidGYHtysJTYo4aJVM3XrWWZOLLWtvIHveB4Qdxd2FfmwGkqWD9aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201933;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=R10N643LUdEpB6naMHUDy1ZQCLlzmw8rYvj+6wXydTs=;
	b=LMx0vmbjyYCMShZhea+VNXxg6N11q4+ImmCz9ssic/tnLAQsWkD4lmVhVvCNv4MM6H1f
	 /QfhrzKniiZb0wmTIeVKYiAYYPNAfKAWSdM6gLCLGDjk794yJ/VYQo/tq9iCbeuCJg7Fq
	 kci8oL9+RMoPyk76oJClPeR1s/RmCn8oG4MsLowx2UPvI24kDm773rjE/MuBm4xOnXPwn
	 P5ZdPV951H8zTKvHL/FIZRSV/dMN4oOJMSIuF4G6WGpXTeI/QWBOS5ZNkpCkivDILGyUK
	 wLjlzNmwmXlIk1+aIHn0uwgezn+5wmQiBi0VVIWGkOM8WUyAO9gI/a71fQo3QA6QY4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RghaHXE3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F10D606A31A;
	Wed,  2 Dec 2026 08:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RghaHXE3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639C81F00893;
	Wed,  2 Dec 2026 08:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201933;
	bh=R10N643LUdEpB6naMHUDy1ZQCLlzmw8rYvj+6wXydTs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=RghaHXE3vYRscFiuVGIbyvuqmRJOkPDzNRgay10VqN2BhiL5Mh4ORXfvMxpvYGUfI
	 KVZzW29oQWBoj7uBUGXINwpq60XcOpyS5tNI/dXQ+B/4VS/z8X3Tw5jrCIoAJEUuJ/
	 Loxr29QiiWHD8/8q/CyML0gZ3nFpGCQrAI9oWNoASGF9sNvn/ZQh/oUUKnXYSyeneq
	 p7UCEwXMAQzScO3C7DVcaWzauM8g+GOFX09iQFmI5ZmoKFUBBi2UoMfmzBTd1sluXR
	 NeAV+x6B7kT1PPw4qeL7r9dTRhNMI9vQpb1S1w5nyYcpo1lL4WvK4ZEyn1hf49EbIe
	 bYftgqo63ABGQ==
From: Christian Brauner <brauner@kernel.org>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: NeilBrown <neil@brown.name>, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261129014126.57380-1-ndokutovich@gmail.com>
References: <20261129014126.57380-1-ndokutovich@gmail.com>
Subject: Re: [PATCH] namei: drop the stale parent parameter from the
 end_removing kernel-doc
Message-Id: <20261202-tiefpunkt-derzeit-befund-f42b6362accf@brauner>
Date: Wed, 02 Dec 2026 09:58:49 +0100
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-04696

On Sun, 29 Nov 2026 04:41:26 +0300, Nikolai Dokutovich wrote:
> end_removing() takes only @child; there is no @parent argument.  The
> child returned by start_removing() already carries what the function
> needs.

Applied to the vfs-7.5.misc branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.misc branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.misc

[1/1] namei: drop the stale parent parameter from the end_removing kernel-doc
      https://git.kernel.org/vfs/vfs/c/ef2888f88ad1

