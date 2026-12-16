Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437618;
	b=uDfnDm3JClO3wlpOfvSU/64Wj1LBu3FUH3mNvK7cPQaVuNv3Wa/13BHqHXIU68ZKNzdv
	 V//d8WRHeESfP69bzbl92GYQG2Xd6UhXrs4aRJqGiZDNMgi4FtPbxegiTF8+X+5yG89Hk
	 ggh3o/K4z3unuXloAcNk1eZAHhqgrNtdoI3DgsNLs3ZUX/WlWhq8Cjr1JHm1ivRK2YPLt
	 Go7hO6N5sHr0ozkwvcvnQBnccTStO6fRyS9Z211KFfwiqgRHVrGm0R3pofG522zWTeFdz
	 IT8lqwI6id1O2l30ufzZid07yybUzCjKhu/3lYkTr8epMcws1ud16A3qZE1MEUp9IRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=75hSy7FMo/G0jPtGXjoiGtYtCrRD9nfrWMyWSHSUrQo=;
	b=fYbTHniOOoSrLQ7D8j11HpUAm8A0QxHwbUgdqPnzn4yWUOjLvUlaV98MxMeylEAQMQj/
	 7QfISsbkzCAqFOnqM8MmcDeFFsWwyTYhUImOtQPQDuG1YswNSs1jLQrB2unlvBISZ4hil
	 G/pZxLnGd0TVXYk2qoXjnCPZxadxL5+WO/o8ysyY1RrAkaHr06lBigzShAuHDpEVsKfmr
	 qdkvDd6SuMz0yjkpiT/PkTy0L2rqGgKZOgsCSW7nVqnM1h6uI+bCpjM5LUl5wZcH56TEl
	 vHcVLGYqroy0f2yiji97z2t1CHG8WKzjmXB44Uu88DN2PDo/0aPt9gcEooNGwAp02lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=dWSVyV6d;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12097606A322
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 16:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12097606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=dWSVyV6d
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so355379a12.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 08:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797437616; x=1798042416; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=75hSy7FMo/G0jPtGXjoiGtYtCrRD9nfrWMyWSHSUrQo=;
        b=dWSVyV6dS/HrjB71TiVsZ7no+Lj8QSqHM/QpmVnRORyY5VLhtzUibTNMub1EalndSp
         xI89YOqByTqhxI8ROZXI0Y0Jbua7wKL1X0wiNuSojA12IyWXNmdrnidX9uY1OJ8oG882
         zohr1UmcZ7nl8UysIJQ3/16GZuG85AYgmCcT0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437616; x=1798042416;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=75hSy7FMo/G0jPtGXjoiGtYtCrRD9nfrWMyWSHSUrQo=;
        b=ZtfTvRM93yNUes+QsQt98YxFC5XLpPwo/NIDkTPrVL+yrbN/sgXOL7z42IAshCESo3
         ONFt1xPq2qYryoV3SZxTDfgqVV5CFEAESCCt+50ryQ7fglDOnj3hFRowwmSbRuHnmUlc
         O1BetvOT2+tg2vrmgk0sYPnu10UR8MZipSateGCI4jZ/wBnpdKhL6gPDiaXS7n9UcffH
         p7BLsmLTb7IbQHDBOH/atUh16I/EayC8dffJckolr5vV8+cagel2MrbgtOa8at6Ez5hN
         83k5cPNlTPiMPJZROr3chmeWzvL2K56fOX3RYsDG9ismyConzzaNnYTk6dMgwt9cTQKC
         V1cQ==
X-Forwarded-Encrypted: i=1; AL+hErHXcZJdcVC+UHk+GdqY8Hibeqd8tu2N8bUBX9PfThu4gwCCRLjLFCuSOQOUQioxfGx/MV3nShBjJfaQ0sQC@vger.kernel.org
X-Gm-Message-State: AB4q+uEVBI2eJrDjEDbInpzlE8MMApuHoFCPuCmFy/jR0Fx99ouJso4t
	x2qMzoz+Ult31Lv+CpleYAs9gfb79J6jgMeyD1Y0wBJICxuYS6oBOesRduwXQ76AuC019vnm86c
	RFTjdJQw=
X-Gm-Gg: AZFdTZfl5vUFMq9kYY3nsvzNc/JkVG4yS3doj9sveBoLPQZ9+Im+pMlPK6JIQvmf1sr
	9Wm9KmAFGBWxRLjE/744DpAXIrX05CmCtiewhXN21T0FA72WEOQXt4e5HNlB8aB3xu/Ara4P6kf
	7wymX3/dZtJT3yLjUSnzDnSH5RgpgZVx5a1QLJnl3KOmqorXJ7Qw851xKbn7RE3hXESDGI6TcnL
	i7woPeQU8ogIx88YirYb+JOCGJVD/hwIRT0d/DHUFDJ7rMjmgoqQlkvLZKMfGzgIUvW9TYsEroH
	Cl5UVsAv969V5G7797oehE0onR9MXoPAGN3P8t5YlsaWoBXXqL3qQ8CxnNGptLz/2nOtcu2jQw9
	meHDAOqmb8c80oBUJYWzPY9Dv3O6sZCnqLvs8mW8Pe0nnYV38Am9bINDJD2Rxa2ZT3hjKg5vlU9
	257h59UfMJolQ9CQatvvbY6I2oE/mmV68kDyNX0KoUzx6D7j5GPoGMwv+QlqKJJHebnvlGWV1No
	kLBfofEcNKgGEBuTrC2WL6WPp9R/rLJLKovq0Par2RU31mIV4m9JUN7W3LzgGtLWmIZY8pRrtLY
	E6Pa8kNKwQRoNZOgQjiBNQ4yDJcm7uJ5quk8SgVjyj9WIW+NFEsmmJngEe0hdd3eV58YoJLRfQi
	qEW5uKvmZveyS42ocYjiUT/M/
X-Received: by 2002:a05:6402:c154:b0:6c3:614c:fa8e with SMTP id 4fb4d7f45d1cf-6ca93ce3a6cmr260366a12.7.1797437616120;
        Wed, 16 Dec 2026 08:13:36 -0800 (PST)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com. [209.85.218.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650e7asm1917417a12.7.2026.12.16.08.13.35
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:13:35 -0800 (PST)
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5588e01920so39122266b.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 08:13:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH4w08GjDu03hC3YbGU0TQbZFXJYnqe6EnZ6fkg3cEZKwxqd4X2fzLyUkFXyzq0hb7GT2q8grnJRo07OmB0@vger.kernel.org
X-Received: by 2002:a17:907:3e25:b0:c52:7629:a9b3 with SMTP id
 a640c23a62f3a-c5691ae254fmr32642266b.25.1797437614863; Wed, 16 Dec 2026
 08:13:34 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner> <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner> <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
 <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
 <20261215-degradieren-barrikaden-beflissen-1e23cab20140@brauner> <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
In-Reply-To: <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 16 Dec 2026 08:13:18 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgtQ26wYC8UR2Nd9+C0O16r4Z0Pzbat7kg-MiKnCARvmg@mail.gmail.com>
X-Gm-Features: Aa3M54ojvjAn1nTdVssKOJCjWgulIIGJNQA0YC4CZs8e_JdOIO6txFkY2SB5EqQ
Message-ID: <CAHk-=wgtQ26wYC8UR2Nd9+C0O16r4Z0Pzbat7kg-MiKnCARvmg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 at 08:07, Christian Brauner <brauner@kernel.org> wrote:
>
> Fwiw, I've PoCed another approach that allows us to catch this at
> compile time using clang 23's context analysis. It's quite obviously
> limited to one compiler right now and a rather new one at that but it
> does catch it during compilation which I find quite appealing.

Ack. This looks sane to me.

              Linus
