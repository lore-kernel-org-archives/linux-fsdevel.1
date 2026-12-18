Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611042;
	b=aqRV42swIxWNfZBcqOiBXqlVBEea+NgdZlAyLjUNcpCB486+piuNpagCfBsFS/r6RIIp
	 OoZwVEzssunV1FQhK4egx8rK7E9WDz5nkeL9mSmKRUPNMmE+XOpT1bGrc6GJtCW49pw0J
	 2Wr05kqB9zI9GgiBOm482VG1ZjUKikg/pJ42BLY1VT5ZrgYkpPK0VHUIJGSeqYSy0HG1X
	 OMs1eOXlV0R3sKQ5dEQ/CLd23lpARQlDpYGVsyDm14+Tl0j5sUcbHgys0enJWlbj55yZz
	 6ZN9GGM0uzEmgUWZAfhX5wKwhX/oIPPTdgmeH57+iCNcYiwYiHz1aWNJtqxryan7ROA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=YGfNjb/y/Hxc+pdrNYTcXjJHV7SciFasccMtmcLyh18=;
	b=KLx4Tnwvmo6kibD30lTpfrk1v1Nhm8+RRvrjJ0FGF7WdIiji2yiYgHFOMZ6Xw5DQP3+C
	 I6oBa4LIrduTgJUxKVvM3nZHS0MBlE+Dvgs/zClUqcCBfzpM0C0bgPdUu6p4cH+hdAGxp
	 4+1SwjGK7uas2heX3iFziqwH3v4DX5AvqAvFo68JGTAwjBGedtYBqPd6Tc6SvxaBWXlz3
	 MnELEGG42C5R5y4iS3uJUipe1rwHre0miMU+d3Xxx1gGWfJS+4YhlLSxJGL6VrChK7iu1
	 HxK6rTEkywdyGU3ozPHmv/xSSUlFw59FWGEGjcG+80QkgNC7Ak7bteOEYO510j42lgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L8WDMOE/";
	arc=none smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35559606A6A8
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 16:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35559606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8WDMOE/
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-9a0f2916d29so566030241.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 08:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611030; x=1798215830; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YGfNjb/y/Hxc+pdrNYTcXjJHV7SciFasccMtmcLyh18=;
        b=L8WDMOE/2xt2WYW+WAQZLdHNmgVtdvNEJb5ISm0Kjs+2pwoautqRXbelsoSlIl4iTl
         efPwbiROk7fDC8mv21Jz04203ClLSSEOUNNysiI5SAY0CRz5HkqANVQBXx7nM4Q0RXny
         2iXRCfSUSF6iM5a4PLPYUr0PLYbISXH2V+jBBpbugj3HQ5VY8+eJHZo6QYkob3YMj0RI
         h3EUmjPHrBAvlfZeBg604mpoGqOEOBNKVGBJKNPPjvu4ztXrQUGwrgBI59AJFv9+t2Zx
         MJOwsLEMQEqfcUhXD41iDUuONx6E3fxiA+dT18lnApZAsyWBi8VKkK63057jgukD2x99
         Mucw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611030; x=1798215830;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YGfNjb/y/Hxc+pdrNYTcXjJHV7SciFasccMtmcLyh18=;
        b=dj4mMVlqO6DjqT5AXi7qf9zyOlvUZkGjbNRYw4GIMiMJPKENVu9iW3IuTjFGyulnlz
         gyjNBDlXvPpI0FU9lJpXUM6HL6f3ymyxeyB55Frc/Id+BfhyFcuj59vVZjhKc4MhCaJk
         uL04rqXQHNVz45p0DmR9mI8pdlzf/c1LNLir1rhTSbwj4ncopU1xaIuzRq0hGSlVPYy6
         sBur1diYw9XKSLR7iNGHroAw31FHzfhuMqPlddNh8DrEna/wvbiQdWoOkTPd5MjYjsG0
         EYr24AmxqXI9NacC2R5sS8SGEn2y1hIarxTiuWqPJ5SbMJFP11yjjKub7TTTsLtLuSXv
         n/YA==
X-Forwarded-Encrypted: i=1; AL+hErFy5SsDL0Jd7duS0iY69mvkwFpEJcErcsNNOid6CQLxOZgOsBzMb8knJ1E8Ohhu35kQlgkFurSuhwE2lxrj@vger.kernel.org
X-Gm-Message-State: AB4q+uHzrQ3FK0FV2Zj8hwTjsgQJvkS6YtNYe1pcNyXBT11alQScY6Gw
	wHFSHJsVw8L4VO+TvGXAgMnmiHmnPE40We380wdThvuT8KLGdlzgWNNm
X-Gm-Gg: AZFdTZdmN2vuNPHyuvYLsaoV8MIYlc18L0srkOVdstOqsxlFRXQBLqOIAcTJQduha1E
	xlmlC3Ihrxp4EjwsNpStduT+VzRntD7wFrIe7lLqVksOKK2kkHoRcz0dcOIfIpENoNuVyMEXqm4
	o22YnN7Y1AthasG9kCUSGXBIYjQfbONeQvL7oO5qOJ6xwz5VubuWtHDNqJw/WzwNlOUkmLjrmqA
	2kg/yHu4oqiEBrCiy/J6PEPNPQa0ZNKy4PUyGJA96l/ZbU6MpzMb18wUf1lXuysaScq4jQ20GEd
	U1POCNhsW6g+em30vXWsuvcHKCAw6d+gpBXINnCqhsgG/iaitA0/a0UgiHbMWmq0VG1pglx8873
	JNog76QLUbzMbOTtGPl4ofRvLDl9GJZATFMPGaaVBVsZ9qrNjVRBxLDitdiGuU2dHGggbMBeWs6
	LBcII8aDoPTVTsR4Ac21QatNxRaJVpyPjVYId1G/LMnf00rlSgKdLWakgpaxOWr+O8BcUUa/qaN
	vBAvB/CEMsMnN98UPFzsXytGEARWqPxe8FYLE6vbsjuJ+qRRSxBYJK90R3jZ70mU8HwUd+Bbjo2
	w4qg0o3W7VMIObTI/dpkH32hlj7sHg6wIFlGvLF+HJuKMUSIf9qjrB7lT6/C7yu04BPpWH3h8R/
	L8QayMT08iNve+RCCf1SormLPNf/oDSLLUW4zj+J18hT756p+oxZXyVU=
X-Received: by 2002:a05:6122:1286:b0:5f1:c972:5f4e with SMTP id 71dfb90a1353d-5f1c9725f51mr1168117e0c.23.1797611029794;
        Fri, 18 Dec 2026 08:23:49 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1cc2e90a3sm704864e0c.0.2026.12.18.08.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:23:49 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 08:23:47 -0800
Message-Id: <DNNZXDNUC1BF.HHNHER7BQFBM@gmail.com>
Cc: <kernel-team@android.com>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <bpf@vger.kernel.org>, <linux-modules@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH v5 0/8] kallsyms: Add KALLSYMS_QUERY_BY_NAME and
 KALLSYMS_QUERY_BY_ADDR ioctls
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Christian Brauner" <brauner@kernel.org>, "Jonathan Corbet"
 <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Daniel Gomez" <da.gomez@kernel.org>, "Sami Tolvanen"
 <samitolvanen@google.com>, "Aaron Tomlin" <atomlin@atomlin.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, "Samuel Wu"
 <wusamuel@google.com>
In-Reply-To: <20261218-imstande-beiwohnen-entnimmt-732463346627@brauner>
References: <20261211013215.2443888-10-wusamuel@google.com> <20261218-imstande-beiwohnen-entnimmt-732463346627@brauner>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 18, 2026 at 11:14 AM Christian Brauner <brauner@kernel.org> wrote:
> [3/8] bpf: Add bpf_kallsyms_query_name()
>       https://git.kernel.org/vfs/vfs/c/be3b1d4466a6

FYI there is a conflict with Emil's
commit eb7f20bd44b7 ("bpf: Speed up kallsyms dumps") in bpf-next.
It's one trivial hunk in include/linux/filter.h.
