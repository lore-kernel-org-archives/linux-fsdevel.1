Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130775;
	b=QarMffWOalYu+DvV1ccDbtpoZ8irBHcQJk1fuH0XhRBzp9jv3LSIoRPe7Alqtij4/ebe
	 XizxXR/Kdsjg79XISTBO/BlhecTvz6QmeEdGHnE2C1+2K2Tx97IELtB9AMP8LYCXd+YKA
	 /8VSS13Rg+6K9qNdTaiN3M0kPCf/KCxy54Dl01apdDn81NCpXuGVH4DjFdbVrzqg6lH4K
	 EwFDF5ciaKVedQ+7lLnTE+sXe1UdtMJ9PJEQxT8qLAmxI0qE5E+hYzbBLSrgIhPfSMTvH
	 wEyWw5ZtT/8fwnVTGPcSLZVbVrjpBKUBX1gp5MrdHu63BQVhmpnNJuES2OqEVdJDHUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130775;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7fABZkZ6gxpc/3ATQD0P+ENBgJ2AwOl9UsrhU1pKVzc=;
	b=FnIcMHv/pHBcMinmf9l7TD8R5a607QBI++cdEMrf6K91TMZiOekopJv3ggXhoZmJ3MQa
	 lMqKnQQcPksS0/S0GlKdcQa4qBbuSIep/VsE9E9O/eORy/JXvE/ghM/VQBft3ksGPOZw/
	 ROdValidSJpCJfY3fwF//QQZ8Rp9MiIlPDZScRGg0MC2HOZl5NtvME5KU7lrH09OYFRen
	 AY+g+RuIaKQZ3ZxcTif0bL2fw3Qk729UV978NjoSZN3Vp96uElJAb30bPQmQwNgumdP+E
	 lm6ITZ+uSQ5h2UJjGSJspgs4R+mehRoxdf1hme2vM0kLC6V69EAbQYA0sybePORaeWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQrjnEi3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B497606A321;
	Thu, 24 Dec 2026 16:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQrjnEi3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3340F1F0181F;
	Thu, 24 Dec 2026 16:46:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798130774;
	bh=7fABZkZ6gxpc/3ATQD0P+ENBgJ2AwOl9UsrhU1pKVzc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hQrjnEi3OQWMdayJkf73b6arDOrYvRYz3KublFG4eNKleYo0COeKdvz+TWQjILmqr
	 sNDepAiZ6EjrexwW3hYdbCQgGBJEHvINOdB8SRX8kbcFyfSaFXQzKLxjJtVxe5+BZ7
	 uDdYm2iLiZ9wLkG/YXFRFBwD7LIOh9UmHy5S4LGCZxUs09/xDG2llBsujPkIKeWPle
	 Y9BbFq1E1HEMQLSVRNwm7R5XLq/1PboxJi6D+A+vQ3RVXvZYdMFap+ivFRaCKUPCG5
	 bxwDTFbUOKTDuuq9RAtvb5REfc9lEQ7nRDL9Pn+7GTicv64VsSt6wZmX3biueGAd3V
	 gntlz+Fs4pugw==
Date: Thu, 24 Dec 2026 16:46:09 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Colin =?utf-8?Q?Sch=C3=A4fer?= <colinwsnm@gmail.com>, 
	Andrew Morton <akpm@linux-foundation.org>, "Liam R . Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Pedro Falcato <pfalcato@suse.de>, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] fs/proc/task_mmu: reduce per-PTE and THP overhead in
 smaps
Message-ID: <ay1LhpFhttuKYmTg@gremlin>
References: <20261222231710.319374-1-colinwsnm@gmail.com>
 <c6f24a01-f3ea-44be-99a6-093f771e6527@kernel.org>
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
In-Reply-To: <c6f24a01-f3ea-44be-99a6-093f771e6527@kernel.org>

On Wed, Dec 23, 2026 at 07:19:54AM +0100, David Hildenbrand (Arm) wrote:
>
> Thanks, ignored:
>
> https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

This'd go through the VMA tree now, so let me say... also ignored :P

Happy holidays, relax, enjoy, and resend when the next cycle opens please!

--
Cheers, Lorenzo
