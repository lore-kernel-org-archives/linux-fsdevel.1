Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768509;
	b=D8mG11EeuC7xb6PJMXe+c35Rcov6F2w0HGS5Q8H42zunts69kpbWN5S2C79bSLu4mTDP
	 o/r6MfD6gVvz46U1MwqDHpIUqCjxTgtHl6iViXe/CAib1UFS1Bq9F9TB1mZzuRNGfR0aG
	 4aY1luifm0pwrkzNxF0bm01vdRLiD8y+OpwloJLtSIIE6l0C5LF5QmdfLhpspZ+gPI83M
	 lw20GI/zz5Iy6CC3Q1/lj3McUJ0iI4hofMQBZC8Xs8fgQLbUMnZ44+IJuh8LnJgRmpaHI
	 tPz/2RzClmUuATgZ8AbQyLT/N1tRDI+Sk+u/iLq3FH+kiwtbdPvKhfrS3Ptymmc+V7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768509;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gZUb4c+aTzrTBh3gorUeNCW4TXbVoj8nv/lxR6FNTFo=;
	b=LTUa8FNzKRNJH21h5NeYdfkl9EakgiAWsQwZY2iySCrZ5/qf4wjMFFKzRUr2vqqlTOXr
	 RS+v4DJu/5UqSEZkrVPgkyb0GpASA1QWb+sOO40cXQFLYScCaWXBbFTS3Gv4DwJvAXDkx
	 3LIm4C2qBlO5ybNp8xalW7XA3W/O2FA45ckHFc4uHe7piReyNlv0QSucjKM2dvKD4WoQt
	 3lyBMuyNu0T3p/oYfNjTZJy3okBl0VSgpl6qz/+2swiMNPGjeXJn8k4EcQCoL6W4SNBW6
	 VASGXGiBpV0dUggN8+RdI2elDHklxvlxA3JjyG9YegNLcWQVZmVZ7lO752w6CyzY+gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Y/fntSpv";
	arc=none smtp.remote-ip=91.218.175.23
Received: from mta0.migadu.com (out-23.mta0.migadu.com [91.218.175.23])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03895606A335
	for <linux-fsdevel@vger.kernel.org>; Sun, 20 Dec 2026 12:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03895606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Y/fntSpv
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gZUb4c+aTzrTBh3gorUeNCW4TXbVoj8nv/lxR6FNTFo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797768506; v=1; x=1798373306;
 b=Y/fntSpviE0G2npEvkz6IvgLcI0EW3XIpr5ek2n2Y3tXqNowECkVIjTMjjUeUrFmDZbOCLaP
 ZvpNXVaVwdDF1PzbrKuyd1uv7eyOS8t9z4gLet6is+YhOT6+2Uxwvtb51F+hyuzkHX4uiVWEgps
 KjbX4Tv63ZrRKAFTa6PYOiPI=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 16292085af560b36;
	Sun, 20 Dec 2026 12:08:26 +0000
X-Mizu-Trace-ID: 16292085af560b36
X-Migadu-Flow: FLOW_OUT
From: Igor Korotin <igor.korotin@linux.dev>
To: Danilo Krummrich <dakr@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Liam R. Howlett <liam@infradead.org>,
 Uladzislau Rezki <urezki@gmail.com>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 Björn Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>,
 Onur Özkan <work@onurozkan.dev>, Lyude Paul <lyude@redhat.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Christian Brauner <brauner@kernel.org>, Rafael J. Wysocki <rafael@kernel.org>,
 Dave Ertman <david.m.ertman@intel.com>, Leon Romanovsky <leon@kernel.org>,
 Paul Moore <paul@paul-moore.com>, Serge Hallyn <sergeh@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
 Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
 Stephen Boyd <sboyd@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Krzysztof Wilczyński <kwilczynski@kernel.org>,
 Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
 Michal Wilczynski <m.wilczynski@samsung.com>, Ira Weiny <iweiny@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Thomas Hellström <thomas.hellstrom@linux.intel.com>,
 Johan Hovold <johan@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>,
 Christian König <christian.koenig@amd.com>, Dave Jiang <dave.jiang@intel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Saeed Mahameed <saeedm@nvidia.com>,
 Zhi Wang <zhiw@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
 Markus Probst <markus.probst@posteo.de>
Cc: Philipp Stanner <phasta@kernel.org>, Oliver Mangold <oliver.mangold@pm.me>,
 Uwe Kleine-König <ukleinek@kernel.org>,
 Benoît du Garreau <benoit@dugarreau.fr>, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, driver-core@lists.linux.dev,
 linux-block@vger.kernel.org, linux-security-module@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-fsdevel@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-pwm@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 linux-serial@vger.kernel.org, Viresh Kumar <viresh.kumar@linaro.org>
Subject: Re: [PATCH v24 4/5] rust: rename `AlwaysRefCounted` to `RefCounted`
In-Reply-To: <20261215-unique-ref-v24-4-ceae387e3f20@kernel.org>
References: <20261215-unique-ref-v24-4-ceae387e3f20@kernel.org>
Message-ID: <1797768503027.bb394381555b4b47b1a5e480fb8a908f@linux.dev>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 12:08:26 +0000

For i2c:

Acked-by: Igor Korotin <igor.korotin@linux.dev>

Igor
