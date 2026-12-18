Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610997;
	b=5tIuWFDv2Q4d9JwqDnFEcWR7rQm1g/0AY4x1nDAHgm0YGHU4yuRztkoetAe2cMX9qeWt
	 ckBZhiZ/ljJVtyl/NZPgAu29jp1FqHtSTbmxxBLw0oivg/Id54mvu58keFY4ZH94D9VU3
	 Xjm8nVGdMrFoaAPmD3LO44HBm7Zy0iaHs6IbJEu1IFuIHupLfUjpd+mwx6mhLu0hjXd+0
	 Is1HbNym1Zgk9WHi07DA0QvsKpmPYO9sZLD0UpQKuIYfPGf55+nqMsQow4dJ6y1BUWYxX
	 sF3LoGmTVJow0WbSt7vjzWFvG9GoA9yooBVf9wK9rUpQVioeF6nJ+K18mpMefvJJdsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=ri58EvAo/69SRu3Vu1+wG/2wWlabnBJZ+m6flr/YEVOyxZnS8ud1+UI6H3nh/hsLaO1Z
	 1e16Zsg4NTBykKIXb9+uzQYWRgdesWA/x53R54bE8WkRn6lfUiDimyqlhJMh5HcFnz8Ss
	 yiCJWWGoWgQfnwrSzloi6Rpjv7MolZ69aMkWAjdabHkzTtzZZjYGv5CuaatTDssLmLw4K
	 Fn+esg/cTn7+cxOVyRpzF0mb6fXa3FuM6OdwUWdN+mRK4j+cP8Pd0KxdCY9fSRJNKQcRy
	 4oeeMr9Xh3OeRH+h+wuU1F5EIAOMkKQchd/764m0ZXPlRtbnphrTwyu1FtxTtQEmOOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJVQXbuQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD042606A32D;
	Fri, 18 Dec 2026 16:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJVQXbuQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 256F31F000DB;
	Fri, 18 Dec 2026 16:23:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610997;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dJVQXbuQe4vQaqfXzW2rBIqWrPIwe+SYqikFyFlQpL9CP5TG+QtA3JDi/Fb6hOMDv
	 es+tlr7BgvWBNJJXLHX0iP8KUEzOZvFFcHVM2aR2mOq3U18Z/m9eS5cBN30bFKu0FD
	 01UX3Xq/cRNcMAH1Fz1oXXbxrQRzZSgyWprPHfVO/GM8FHkoE8gEpTsZuXnX/i26dD
	 4B9tTk3HLqtz+zJa/EztxcnO2Jyzz5OrhKQwz4cnmAN7kOoFqvLw0abfviNi/NkA4n
	 YITO6mb2nKOuYo6ePaNAmlB5u1VxVZF288+M/TAyVK2LEtZ7mVuvSO0FPtaDmL5do2
	 XJznKRzK2faIA==
From: netdev-bot+sinfo@kernel.org
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Jeff Layton <jlayton@kernel.org>,
 Chuck Lever <cel@kernel.org>, Alexander Mikhalitsyn <alex@amutable.com>,
 Jan Kara <jack@suse.cz>, Alexander Aring <alex.aring@gmail.com>,
 Amir Goldstein <amir73il@gmail.com>,
 Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>,
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 Jason Wang <jasowangio@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-fsdevel@vger.kernel.org, linux-serial@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] fcntl: store the thread group's pid as the file owner
Date: Fri, 18 Dec 2026 16:23:15 +0000
Message-ID: <179761099572.382735.1809869700977266929@kernel.org>
In-Reply-To: <20261218103344.46366-1-dennylin0707@gmail.com>
References: <20261218103344.46366-1-dennylin0707@gmail.com>
Auto-Submitted: auto-generated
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

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
