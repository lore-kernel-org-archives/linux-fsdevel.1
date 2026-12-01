Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122249;
	b=aKyJs0Y2klvBVN7G5/4lCAnuYGyT9vdXBSPZo9fBqux8DC4iw324uExSiOmgTGtIKW9G
	 k1ObxJIMBJm1xjNZ7CEGJuWFD5YZ11q4z+PnG6qiN/6u5/rIH6UhTvSEaIwt+f+3amuQw
	 v/i7S/aKEn4H0Y1HYGoHjxE8e6yMFwC3jQo/Ly56TN9ute1+n682jvdENaBn/p6w+NTNF
	 cBTpvp+gUp/ZNIBtxHB28Ab7Irw6z9edBktmcfjBG4Tz4aG4uNhOKaYehFUc9IESh7+Nt
	 J9d38vEHeJU/2OSEL/vX16FtYl3L8d79/c3E+vgmSbJ7KDgVvcIEYIamCygcON2HWXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122249;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wPYbguI3jZPjAO4HQJ3wvdwsflQVCrxLK6IUq2RyYq8=;
	b=b1K0TPDRNIPNhIKTN+M58lPzx9aNf7+fFnp73RKlOau2MtdkWEykUyEFRwqg89YIy2g8
	 hzQfUQFEHm3KU+YHAkPCuRLA9hjnqjbDJVw6lfCZesFgpzQn2VAPrHWtOXQ0u8nBRMNcP
	 dRSABEr7atMZranhSjIH4E7a1haHOs/YwX35eSjlspNiIlutcokF9kVRGA7BgBgWTMR59
	 wtP9edDxAfK1fkfBrZnIZ5wLYWnh2bHbZ5RXEY3vUtVvGC2GQ+P/8nw5u+5CvnVEXOqNi
	 +oBheOZjBqgsot79NaD1sNPXm6XRehl/Yi9v0/JuavRxll4f1hohAlRWBpPJs+KgVLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADap3rgZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10898606A32F;
	Tue,  1 Dec 2026 10:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADap3rgZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BB561F00898;
	Tue,  1 Dec 2026 10:50:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122248;
	bh=wPYbguI3jZPjAO4HQJ3wvdwsflQVCrxLK6IUq2RyYq8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ADap3rgZaHN1KH+EB/nSW/MMLPUGwWyP0RqAvmEMGjOmnmBCFExjZBXu7PDbhqhJE
	 T7vnABVyVf8pvt5loeAbgxdE4QZ0Wrdz+2QkDKE4JjUXuhvjr6kMrNV3vdc0H4yrFu
	 yjpy4oSQuF56XwjK5am5ZO1HVywwp4qvMt9rwpdOqw0fPiaesmyfj52r0cVNsXpXgz
	 k8vliDXO2rkksbLa5yKapio3IGyvmYZRh7+VED3AW4B1dVV9dAjdZhUOK8lxNbOoki
	 vTblVjT0bRV28x+ED4FHr2B2KkVc0SIg0VkEyaYkAaQccGs7kpDKuA3826VH/+EOtx
	 upHAwH2ehWjrQ==
Date: Tue, 1 Dec 2026 10:50:37 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Jan Harkes <jaharkes@cs.cmu.edu>, coda@cs.cmu.edu, 
	Andrew Morton <akpm@linux-foundation.org>, David Rheinsberg <david@readahead.eu>, 
	Hugh Dickins <hughd@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, David Hildenbrand <david@kernel.org>, 
	Jann Horn <jannh@google.com>, Alex Shi <alexs@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Pedro Falcato <pfalcato@suse.de>, 
	David Rientjes <rientjes@google.com>, Rik van Riel <riel@redhat.com>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, Arnd Bergmann <arnd@arndb.de>, 
	Stephen Rothwell <sfr@canb.auug.org.au>, Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: codalist@coda.cs.cmu.edu, linux-mm@kvack.org, 
	Andrei Vagin <avagin@gmail.com>, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] coda: never point a file's f_mapping at a
 container's mapping
Message-ID: <aw6mQyI1XWAuPHG_@gremlin>
References: <20261127-mlock-madvise-mprotect-ai-fixes-v1-0-e46b2b1eb435@kernel.org>
 <20261127-mlock-madvise-mprotect-ai-fixes-v1-1-e46b2b1eb435@kernel.org>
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
In-Reply-To: <20261127-mlock-madvise-mprotect-ai-fixes-v1-1-e46b2b1eb435@kernel.org>

Jan - can I leave this patch with you to figure out and either take through your
tree or if you feel an alternative solution is better to handle yourself?

We can take the remaining 3/4 in mm.

Thanks!

--
Cheers, Lorenzo
