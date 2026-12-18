Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598418;
	b=oPKaW++Y/gTrnALF166W9VYJixUBnJ4Wqa150PyLzWaZk6KTBBjYbhZX/iE661QEqiVM
	 vBn79eDDx0J/CmRNoT80C8f9G8ZBCBFsHg0NwLa2f0RlU/nCe4ccuyiVdqroi8IUZwYtH
	 NNzxpdtmQBYcMnU3q/wO3c3lTGDjJTV0XjyaOOHkPfo/WaqwJxGYhwPuXM3CRqj7Ao6VV
	 n47ptJefUbaH0wIJREl63YmfL7GJOK179C0ID434kcDOUIkEJx09sKZaXY5qne6BqOo4O
	 omz+MLMcYzheFRzOCkJi4J+mMDau9cNPfWqNrTLgnwYE85Pz19v0w1y3aJTBJNCbB4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598418;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FnyBgL22vJMt1yEnKxwOcuXitFKl3mTECzrIbN9LY8I=;
	b=XofExBpykw91lnRVnU5TnYL31qoFENLJOUq+DnhEiJqb2yM8vOzZTZJUWrAeOs2gvr1m
	 +D2+b52EhYnu6T6o2yj12ew0fVC0xrJ/KUcxede9KjP35U1ZPq9t0GqqW+ZmSqmY8hJUQ
	 GzSMIzzeQLvMiP3a3gMbLt3yc+HLZMHnPZb688PmqhtdTIJ4UEjmj8q/rT1FnWgqjl5Jn
	 srkQc+W38+BOMVzzNLBkqeQSZp9jInSwtFtuY2WOFUSkI6TMZCEEhU9U3aKJ+0Alb5q9d
	 fxCKYrRkpC0rAJTDHUXFMZWi2ILj+N/jZD8wSTAFajfwCWIo0ftgcJrA/0K5Uu5acVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouPH2f00;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B95860A2614;
	Fri, 18 Dec 2026 12:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouPH2f00
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 705111F000DA;
	Fri, 18 Dec 2026 12:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598417;
	bh=FnyBgL22vJMt1yEnKxwOcuXitFKl3mTECzrIbN9LY8I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ouPH2f00le2KfbM/tCz+WPBI9k26A1raQ8Vyb5nOg0dD7z6A1CkfWOKiWZObPxZjs
	 vsl4/dWDA1n4p7dxlhRuXQDB9kovNR1FSuq3dilYoUV/LegmDYdp+P0cSRKi8EYLO1
	 VV7rj/yRN9jWk7BvrTBoZgomKDtZUZMBrI27htmb50JY/YclIYZNBlPH0a02u7cTW1
	 ya18DyFmlRLDcphdRKDSjIcGpUCShrlNjhU2hBEgBTemMrn7traBBXnAGnrSP7uFGK
	 HfAFnGrtcbE5FLpbaxtELC8ALp3UV1R35f7kbJzgSHYW0Hxde6fqj+LrcaFyfm1+3H
	 2lTZ/c+9GMW+A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	majortomtosourcecontrol@gmail.com,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	Josef Bacik <jbacik@fb.com>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>,
	Julian Sun <sunjunchao@bytedance.com>,
	John Day <jday@21sw.us>
Subject: Re: [PATCH 6.12.y v2 0/2] fs: avoid repeated scans in evict_inodes()
Date: Fri, 18 Dec 2026 07:52:51 -0500
Message-ID: <2026-12-17-1-daily-reply-0033@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215185050.4064372-1-jday@21sw.us>
References: <20261215185050.4064372-1-jday@21sw.us>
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

> [PATCH 6.12.y v2 0/2] fs: avoid repeated scans in evict_inodes()

Queued the series for 6.12, thanks.

-- 
Thanks,
Sasha
