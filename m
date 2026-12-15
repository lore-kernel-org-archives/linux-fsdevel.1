Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339322;
	b=yP7Sy6BC1LqLZBkksgxbqNFPcrwZUwGPxLkwEp7qp79pd/yVrykDtw/TkQaka7uI1pf6
	 PGr7inXI2SoYm0h9YYbHdoHlagHhiYiN+PyB9kXjnp1Kt10jQA8u1nNYoGJSVTM0TwgZi
	 RsImATSuImr5deVJlKEFaqz9LjWPJ4VD/4caV5pQXWKdlPbw2gmlIrB5A46g5iU/zStBs
	 t3zXt73osNTk+6qzPfWuI2J6jQ90Zb8Lyst19RQWCr/ssBwauJ0D9GYqu/o9sJOSr8xrN
	 gAWA2N0qPHZFFKzvBAlHWxbjHqua8fv6y5T8AFQW/M1+Fz2fEF4QqYjCD60sKJmzOqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339322;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mbVPKf1HobIdfHTkQQKYSRsDkTkp90FNkY6PRmUYtTg=;
	b=YR4jVBXR0r7EwUPliuZxrWlAdaeO/x3N/YO5c72IomoRI2cMUI7Pj5W2ICu8kAGbLiW9
	 Y9ny+VGiVEaOIVHgDqau1nVo47ouEtIP/JSYEJ5G73o9R+LejZPeuc1myOm95AzPrjNYC
	 iPECpMdX/EhnlScHR8UYisFILruv9cY6xKXkRWi8cqSNuqu+LvJWKKnM23Z3wDwiE6YEs
	 96CG5/1GIvjnZU4Y6vetrPtCerOAUfgDH8WEkwt7RMzBq0EiNNN3q0H+v+jqsRCgNPg7U
	 oGc+6sRACuCgz+VMK9COLeaq7gLJ/TqtUUGfLZ+V1CQ6/aIY1gjxaKdc9Onsne1MYXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A02wOMy0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41414606A31D;
	Tue, 15 Dec 2026 12:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A02wOMy0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E8651F01564;
	Tue, 15 Dec 2026 12:55:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797339321;
	bh=mbVPKf1HobIdfHTkQQKYSRsDkTkp90FNkY6PRmUYtTg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A02wOMy08Pq9JhCJg0Apmn44ddPQnCcos9sFF3SUWmBSir6tD+kmBNtoO4tEDaS0G
	 4oixGYrfpHA7uuCdIotVPuv39sk3JsKujIaK1/HpVAvX6h+BYNTjPyAbPWbLgTp7pO
	 S28E76ky5VaCNbLDOOkUWZxx5Edd5ldLXMsPwqnZUgr7rTaQQxFHbKzxPGMpY5/41Y
	 3HGGnWTnTEgL+cY0MQd4SKBaP5s7eprt3kjy0eDJg330R2bB1mNU0MrZxH+jNDoHVg
	 uHB3QGtINTClQjgh6JbD9oyHQsCGZ4DJVUlJIZ+qqwGhzer+xVc1IoB2VOnbap5lt/
	 IDNfiTkRNvKeA==
From: Sasha Levin <sashal@kernel.org>
To: Suren Baghdasaryan <surenb@google.com>
Cc: Sasha Levin <sashal@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian Brauner <brauner@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Abhishek Bapat <abhishekbapat@google.com>,
	Hao Ge <hao.ge@linux.dev>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: linux-next: manual merge of the fs-next tree with the mm tree
Date: Tue, 15 Dec 2026 07:55:19 -0500
Message-ID: <20261215125519.2417921-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAJuCfpGthqDB0XFtzsAXKKC8TOu+x0tpXX_qv6BLSEG=9JB-tw@mail.gmail.com>
References: <ayAFbiq0ReugLA_F@sirena.org.uk> <20261215004057.765865-1-sashal@kernel.org> <CAJuCfpGthqDB0XFtzsAXKKC8TOu+x0tpXX_qv6BLSEG=9JB-tw@mail.gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 05:32:16PM -0800, Suren Baghdasaryan wrote:
>One point of confusion to clarify: Mark's email says that the
>conflicting patch is 9614a3959d6a7 ("mm/show_mem: avoid unsafe locking
>when reporting allocation profiling"). I don't think that patch is
>involved in this coflict, instead I think it's the "alloc_tag:
>Introduce IOCTLs to toggle allocation tracepoints". Please correct me
>if I missed something.

It's both, they're two separate problems.

The conflict git reports is only in the #include block: 9614a3959d6a
("mm/show_mem: avoid unsafe locking when reporting allocation
profiling") adds <linux/panic.h> and <linux/preempt.h> right above the
<linux/compat.h> include that d7c2fa638f96 ("alloc_tag: let procfs copy
the ioctl arguments of /proc/allocinfo") removes. That's the one Mark's
mail is about.

02b683caebd4 ("alloc_tag: introduce IOCTLs to toggle allocation
tracepoints") merges without a conflict, so git doesn't flag it, but
the new command ends up missing from allocinfo_ioctl_args. That's the
part my patch fixes.

-- 
Thanks,
Sasha
