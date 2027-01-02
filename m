Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907422;
	b=ZRFM3hA5doKfTWEy87Jn2zz4JrnU8CK5L9+aJ2R+DqUphCz/S1OoCPeHIvqWZQNyDIYK
	 4Ylg+z2gb3HByn8NCSi/wmnczYauvyNVQfElYa+qtcUSeOwN5/JUvilJ6qMWyv456UmkQ
	 Mk9l6vR861bAHnZKnr+fXe4W62uS8dx7KPoTXTPtJdnluTqgwEf55EiO/C0/hKxEtQUsf
	 6OVuTsB4MwyVA53sLlIPA/AikcSChYKSVpgvmdQ41JICQP7NNt8eqbKuECHlzOyoxQrY0
	 twkxhpFxS3nOGjYI+07jdwp3QjizumpabhZ8s/mkwYnMG/FVGmZEjCDi6FXYSBbakeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907422;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7Ls3leg/+UYfVlYTNGAaBc0PvBhDaLOmsEh7On3N0Z4=;
	b=ywJ1ZEMYHEJQwxB17l2lzNLpCgdLMlqZtsJ+xLGrRhIehaU+RI/YS5wJBpCuEN0ITupu
	 yIhS6tPgJ1atWrNmOS3Y7ZJNsK7tQUinOuRlW/LLIB6/HloCd4VhdM9hqcAy3d3gnhIWi
	 Pys9vcCzeE9WI3IBlrzscpXRccx1Qm//KDHgMxLfvjgNY41S5xQy4Hx7k5W5AytXQDus7
	 vTXESksbBJMSs6lYxEm93lc6J8mH6//V8BDhoQ76QpW9E8BMG7hCvGIfxlR+lZuj0jIOR
	 tI3PG3FSLeDZW77PFVMFpfprzkhI6sjEKcB+lMJP5FdZ5YKLgdyO+X4mU4XQhaweQYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAi2WsvD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2C6606A696;
	Sat,  2 Jan 2027 16:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAi2WsvD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48AF01F000D2;
	Sat,  2 Jan 2027 16:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798907422;
	bh=7Ls3leg/+UYfVlYTNGAaBc0PvBhDaLOmsEh7On3N0Z4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PAi2WsvDtBb1ywlDi3TemRHkdalnCID5KtiON+Q6ygA+y8R8RkXhm9j9iZB1l4zrk
	 zFUFeFXBfAZgPrMPt/tyA1aPSrBk6RytzX7cNZAGHX8xtaqz3LQpSbrctEH8OtMG6c
	 Tuq2V2SpXCNGhOUEP02t60XjIl0khXP3an4+ukU8r8U6Zwb1qJCwsv5NuxlV9iw7Eq
	 TnnlTiZfl4j4OKHA7N1tsnuf+3N6h8gf1ZKDaVujTTfP1xEy8TBJL4NUNG7WrFxEUW
	 USzN5o0FSuCM3r86jEiPSZrKvAuU4tPb7DqKJfpG3y8J7BfhW4rorFA3QPt2M3LuAk
	 lycGqNsV79s+Q==
From: Sasha Levin <sashal@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	cel@kernel.org,
	jlayton@kernel.org,
	amir73il@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org
Subject: Re: [PATCH 6.1.y v2] exportfs: Release the get_name() directory file synchronously
Date: Sat,  2 Jan 2027 11:30:00 -0500
Message-ID: <2027-01-01-1-daily-reply-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101074558.564-1-liu1298662399@gmail.com>
References: <20270101074558.564-1-liu1298662399@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Jan 01, 2027 at 11:45:58AM +0400, Jiawen Liu wrote:
> [ Upstream commit 49184daab01674ca400cbef58ee101dba6dbbb9d ]

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
