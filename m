Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129521;
	b=zuV4fs20pkNUmGxVBgJyoO2E9Yh2DIhMazjdS/Wm0eOpkLzvMJiCEZGsV7D2X3xA1Lv5
	 +WY0oQ6BGyP8wB12YDZfZJkfRuqGa7xXJrZkELHyi8l6pVoYwFLvetWm2q3PM+6JR/bKt
	 dbpl9neUmGco81mOD5jbkP6Xw6eRL9ufCh8WdXt4zh1f8iD8A0yhvrL2sIWdlb7gVMO6X
	 nMrpoUICkk4bH0rV+c7F/EBcCGAqu57hcZcyGrhsjVIst/8byLcPaYsujtgkJuCdK1Dhu
	 5KIxKRyEIDIDWM7ShgEF9adJTUAkleWmUeM5r3kngyO1QTGyHW97xx+sZDxpK4w1GwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129521;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Ag1LehltU3na2c63VVBqWVytONoYZuzbDe2qkjY/QZ8=;
	b=a+I2cELg15tqopahj8muBBsfhJuqJX/vYFLxlYt/2iuPALG9/2pNEtylfPpzSbhLSz0L
	 8/8jhTd3EScrKDiWaLuA0kdeeatZdRUXyol8PDKfWDM9bPmpyDZa7Lcv4GdpRVDhLQbvs
	 KcKK7JuhhZQtraesJM5/RJOG7QU1NUGJKaOTqJZ70/GwqmaMBS0YSCqnyBoC6UjbznVCJ
	 AYEeRNa5PKXb+Xrwp/BrgiNwEIFk5Gfs2XeTM5/Of2tJK+trhQPXdUqBEm5RuIxI//hot
	 FNTuU9e16tWd2UKqGwhSVy19yJh1waowM0UMIHdMDuKLPFK8dbfBUeihqzMoPO+IsdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=djZKZ7Tv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE429606A31A;
	Tue,  1 Dec 2026 12:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=djZKZ7Tv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B76831F000C1;
	Tue,  1 Dec 2026 12:51:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129521;
	bh=Ag1LehltU3na2c63VVBqWVytONoYZuzbDe2qkjY/QZ8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=djZKZ7Tv3kBfHZw+WvGq56nQdhlFmyZ1AP6/XgfhzJerqku2QsC6cSJvIzEk58yNR
	 /VcuE+hbCjH7voqB96oJZ5ij7y3br37ShfDIAw5ETi4nFouDt5n2M9k+BfK0sIO06t
	 Ch3OGdPvPpZjn1Ka1s6pedjs/ijm4Ssvc+yJpnju7ojktoFmiHoaFGhn7jTPxv/Jg1
	 M3toV61wNiPCZJWrsBVzMqD9QA226j18IkTCCORn6fmHED1M3yYXGJX6GxjtMWgD8x
	 h3OlRVTcA1E5WmtyKV+1Q9rC6XmvaRFdo3v1Ke6Mm9hd1dXeR/dPvLal+6GqoNnwFi
	 oRA9jyv63wusw==
From: Christian Brauner <brauner@kernel.org>
To: linux-fsdevel@vger.kernel.org, Arbab Haider <arbabhaider649@gmail.com>
Cc: linux-kernel@vger.kernel.org, akpm@linux-foundation.org, 
 syzbot+6a0633f11d3fb88860bf@syzkaller.appspotmail.com, 
 stable@vger.kernel.org
In-Reply-To: <20261120220355.137600-1-arbabhaider649@gmail.com>
References: <20261120220355.137600-1-arbabhaider649@gmail.com>
Subject: Re: [PATCH] qnx6: fix divide-by-zero and silent magic check in
 qnx6_mmi_fill_super()
Message-Id: <20261201-ehegatte-inflation-faktor-2416e6ae289b@brauner>
Date: Tue, 01 Dec 2026 13:51:57 +0100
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

On Sat, 21 Nov 2026 03:03:54 +0500, Arbab Haider wrote:
> syzbot reported a divide error in qnx6_mmi_fill_super() when mounting an
> all-zero block device with MS_SILENT and the "mmi_fs" mount option:
> 
>   Oops: divide error: 0000 [#1] SMP KASAN PTI
>   RIP: 0010:qnx6_mmi_fill_super+0x228/0x870 fs/qnx6/super_mmi.c:68
> 
> Two issues combine to trigger this crash:
> 
> [...]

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

[1/1] qnx6: fix divide-by-zero and silent magic check in qnx6_mmi_fill_super()
      https://git.kernel.org/vfs/vfs/c/c882cfcb917c

