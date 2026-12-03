Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293973;
	b=FTh2x0fD+UvTMV2Ip2jshs/12xEjA51MVFdYZMmbpUkdlf1Qr6UdPwgKvbikZRYIaM0v
	 Z0IcqU5+W/GF8oiYrPBtbo8aDq2L02IhFK137JNm5xG6RwfOI7jkCr/RvEv1S+xR1A/Hc
	 o+ktVAlfPTG2XHkfVaRFl7jVQNPz3Cjk8CnKsm9LIsqyheSpD7qxcIWIhBYYUvhcMnEsZ
	 jfaOzEputUMX02FTLhP6XMG+Wn2WMC3+h2JGPPVm60wlWIVsu8uaKq0cgPjbDM9guN7th
	 +M6kUPD5/sCvpcb4TIDbXZwwnv7INGyN48E3jegcTpspra0n4BaMreOgTPaCAgslnaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YdumZwDF/RI5xaUI+zugLTci/Cxrxp3c9o7x1Jb9SvM=;
	b=xI5U0u/V5PIpN2R6F6MXxXDc1Xfqp3LYMhqRMFMOobR+vKkjvzk0t0MGq0CsErVrjR8V
	 WSUrQ8T7O8omV7XoTVUdCt3bvXBCBStqiFqR2o256SlPT4efcpDmIp5kVKdAu6T7Chzdp
	 C8pYcNRKL6Y5h6d3U0TQqdCsjL/ghSI3myPgid5tJnxf3T8daor7oEMbAYMBpcquRUOUh
	 IuOtkkaU8jlCrjg+qD31JpHgPhsQw4fpERgJlBvvdzMJdaQ+dXmSuxSJ3Vtzmst3zmav2
	 TO1CC63+XyJnwftA4tajbYF/Gsbgbgp/+pjKWrqzmgrysjxloQNO0EZmD2cL2Ko4Suw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jynIt1W3;
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91853606A32D
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 10:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91853606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jynIt1W3
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso10261941eec.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 03 Dec 2026 02:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796293973; x=1796898773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YdumZwDF/RI5xaUI+zugLTci/Cxrxp3c9o7x1Jb9SvM=;
        b=jynIt1W3dolN4kojrSo76y42oUF09v4h4n9KiR2vDUyL3u6ak7cE6ZjdQQybr+D568
         6otF0fxutu0nq4Ru1KTxSsnbTpw6kNyUMLJ7rCbs4GZDPLmmbGOi4yhvLv5ISaNoytL3
         VJA412CFwQKOztRYCf96he2Dw7l/6ySz4GDZrQiUpwMJodbOoCp1JEdzChSBE3Hkj54u
         v3facqSzLJ7gRpxV/lKBkRUdXajUUyT62goiRxxPFsqy+mm+ciUm+9o6OzgqONl2iTFF
         zbfRkIzPRc+UtivL6Hbyt2DC8JZN0OfB+t0cPHl9knahzqgNQFA/sToDwKVnNlpNJ2Fo
         +EMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293973; x=1796898773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YdumZwDF/RI5xaUI+zugLTci/Cxrxp3c9o7x1Jb9SvM=;
        b=UNBM/5RdtFT1bSK3Dwg2pcbDKf9clCgHs8F5BKOrwdDvRWuzUkM0Lbz8uNJnpqaNuh
         po6h1HREtU5LDJf0jxf3UmKbouDS9VugIP3LaJkEp8J9GIFz4cNbcrJaP2Zo/s5oZwvx
         Q2of60FaOOJNhKt3rbuDEKKaHnOZCoD9CnVxSji7vpg1fUXRNSNVhJtXuHC5sqleObS5
         Qd4Nm4/iWKHjRJ2nZ5spQsgl32/CX2avKN0481h8LtvaCH3+yGiGQOqcrvt1KjFssmjR
         AJjadSFtES3yseTFXjbAA4vAhhjsQ0rC+4ma4OpuvXW9kPQUY/hYsc7P5OrOTGkijxAN
         T3Tw==
X-Forwarded-Encrypted: i=1; AL+hErGjuI1RJnwgDjDsJrwQCwtw28Fbvj7GHxzJmxGGWHH+KxNG1grz4OMTlzTprvRqj6RxnNAAZQxm76mQhCwD@vger.kernel.org
X-Gm-Message-State: APuU4Z/IgU8EVvQMG50d2xgU7lUH/m3GQnRggFPD5SpeY5t/uyjOx0K3
	joHvYJGjzHgw0IL8LeHg2SRg0HsGDQFGwHz90JIzM8itZboW+/MZAKF0
X-Gm-Gg: AZFdTZcDx4+33KuM8Z4ZeGaI/2y4hQ6kfgVnNXxXe3xLnX8S8uI3OJWYUVMy11jyD07
	X7qec/+VHnbDdHF2rPDp1rw7gzqa8hNNdyS6CQTS12q+OpowYFL88/+Sqc7MnX7OiVMJpaAaKzg
	U7YRIGWiAAUT997H1g7Pa6i1kwTR1kMrqvsJnUN3De5dYWdvjeIO3eecHt2Uprul1BtA66jp4Ur
	+2IBafE7ufaDQIKPeuWzVHVnusblKAWpwDHXr5iktZVSxHT5SvqnBY6Qc9pbAvYyLBNYXgCAbuF
	Uc5VjSFkSkQmZrOmsQj4EnMiF9H1cxn4rqXzt+iyLqu4Mpm7ZgtnpkS5ttWLAG/fdkD/UgrQvQJ
	+VFfumc7bLI3CvmQbCEKfiKfUco1OlhOBX4SxMaAKCb1xx2rmv12sTRnQZw/igqNodjz2zill+a
	k/c42GqKDjcCQepfHY1IFzhBplwp61VRAwvjrPKE3zhgXuhN6IZ0dyZ3J+zGqhX326JVdnqnI31
	0xp9DSmLoy+TL7OBb3yD/nbQyotW4wtD4DZ0ibDl8UP5voolwIBRe0hGVEHfWYKLnw7XCx9Y+9q
	JAQO3cFKVMT7CClpfzjes0rfkUnA4EXVmymWRMQK9G9XHbVilgKawG4r
X-Received: by 2002:a05:7300:c00f:10b0:384:bc32:fe6b with SMTP id 5a478bee46e88-3856e63b194mr49536252eec.13.1796293972666;
        Thu, 03 Dec 2026 02:32:52 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm66843620eec.2.2026.12.03.02.32.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:32:52 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+d608d486bd3b7062bafc@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] proc: use pid_has_task() in proc_inode_is_dead()
Date: Thu,  3 Dec 2026 10:32:25 +0000
Message-ID: <20261203103225.3927359-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axE00Wj_a4LVpH7V@redhat.com>
References: <20261202175210.4123870-1-zhangjiayi1014@gmail.com> <axE00Wj_a4LVpH7V@redhat.com>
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

On 12/03, Oleg Nesterov wrote:
> The same change is alredy in Christian' tree, see
>
> [PATCH] proc: use pid_has_task() in proc_inode_is_dead()
> https://lore.kernel.org/all/atObuVZXbl9n-zFq@redhat.com/

Thanks, Oleg. I missed your patch when I checked for existing fixes.
Please drop mine.

#syz fix: proc: use pid_has_task() in proc_inode_is_dead()
