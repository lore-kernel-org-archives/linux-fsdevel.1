Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005974;
	b=z+UnclUfm4PSN+W6CO3btZyWGq/SA3SkVUTKEhrEZaOdemaGdCvnCbVT8V7FvTirvqdq
	 NanK5/FAK58HHCNoNYr0lKpFfGKIbVeEy/K4EWBCGJJfcEwQXmOzIBzDlysZggMSIo/0Q
	 2GYCT7ORkRQY8Zv4Vwd5i9IRDVxMqduoZIOzvF4Ymq+4ulnkKVENhJnNEiAfWMCzf/Jbh
	 f8iUP1a0QxJHpxF8uvWaTqDRPJlJxacNd3L06NDBmXEYbsMPfcL1Q4sa1pCK2N1rsikXn
	 cl3arX1XieSodhs+urY7ZuEcCV7SejoLa82818EO9G7M9Fe/6Ddcsb8+npMbFwe8uoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005974;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=HgFADCyBc64I34yumJnoRaC/9Lan8M80gkh7z/cUO70=;
	b=lknPh4wHOfTw0OTnIRpkBEK/OyycsUUmCcxEn/biUDWi/OVpdo0pF1bZy4vo1iNBmdlv
	 nhxxIE0VmybRAJTf+GB4Ntb1/Ab9eaZ8QHp59QD4RSHAklKgJ530yQm8X4xaJASziB72m
	 4JKJZfk4bpOPeqOJgraJXdWq4ngQNMAun17eLYNHaXyF6eOE5JmdDqvhAf3DNau7Vy+Ix
	 n9sq1BDdjM6o9dTOQGDNfozzSPwx/Z7aeJaFdfmQ5nJ+mcEKGwwUd07zttlypwEurDKOo
	 91u/oIlRU9nzfqQTl1wisFuZXFdikvcyoQ6+8FosW6qVAGgK6mzp7l6sCYPNTavpbZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=jAoT0yTg;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DI86Rib8;
	arc=none smtp.remote-ip=202.12.124.136
Received: from flow-b1-smtp.messagingengine.com (flow-b1-smtp.messagingengine.com [202.12.124.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2239606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 16:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2239606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=jAoT0yTg;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DI86Rib8
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 6AD291301F91
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 11:19:32 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 11 Dec 2026 11:19:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797005968; x=1797009568; bh=Hg
	FADCyBc64I34yumJnoRaC/9Lan8M80gkh7z/cUO70=; b=jAoT0yTgQPhKszm+6D
	mWAH0ggQvi3RgO0D9t3di8QmbLccx3XbUl7tSk6fl6f7kYR3FXawCPw4UXrMBW9n
	Q8pcq6Jh3RDBWYOhGqb8obOVaXqS+gvMsTnQ1U3PTodWhacQlSdS13yB6ss1LDJN
	sCdmjC9nPYt+Vq/Jx1nEv7waJ2cbornAt3XI9vwpReBFZ30gaMgx/sh8y2HRhTlE
	IwtTFUH0Thl8ARFKHDWAYP6qL/TZIRY7QxcJnS7P8Q8YK9+UqHCJG7bCi9qBmK+D
	TiG/UHvxILGXXQyDNeLDAHWLKfSAcxoreMrpNMHTMbZ7QkohFfbeKONOeSpfHKM7
	TjiA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797005968; x=1797009568; bh=HgFADCyBc64I34yumJnoRaC/9Lan
	8M80gkh7z/cUO70=; b=DI86Rib8lshccnnFF34Hyk+DgJcFwzeo/Axe/7AfFZel
	Loto0EM/+2fGj+8vNbuF0WbfFG4A9FeZE44w6+3tIl4KL/g4BIr3dffUH9eZtAKL
	WxbXkM4NbZO7LA7DnuJRtRiHV1KnjujyiIoCSUIVjDrpRYDnH3drfT6CZjORvPvW
	Mg92/sa+Mxr2hJ9ZnDcBtBssplcsXw7xyXlPV1JMBhJdLlrUl+5NjQM261gYWcmr
	CSLIvb/BWEI9OgpqcB9IOVj7Takc5Rr71HAKV2ZjXt7U8+h7AYlTQ4ts9WFjdHR1
	C/0ppvVW8iF+sbvsamqkarAvcJiHnQHMegvNWvBo6A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797005968; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:TBBozK18DFqu58ERWKaIwLQ4e7e5mCv0hOPXATunMSWm9eS
	yCKI4DE+ATd9UgE7oDWvqYbrHvAjj3oBC4UeyOx9Q3elxp/6+Ky23mIO3KEDIKXL
	J42wg1KvOmK3NsU91cCEeQN6L9kMuhWWU63mAkLjWY5Zx/o5OqVdPw2LjhlGreJI
	3h1ENrt4m7udVIr+S/aW8WL4kqRKK5KiGoM+7RG8vuFDG5CUh+DZwQwJUKZWZQ26
	JNmuJzY7IcOAYH7NVBDzuXE7mu9IF0XNI70H88JGc9LBHiLdW5YzBWBhdbm0K0Yl
	lHTVXrERPQKzDD3Wy5iaOttWPjtm8AHm5PItnxw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:mXphdaNPSxiaYIftrGQDKfQkjWUW6x1EFoXe2onh6xM=:LP9RrtVMlTaHYarq6EkOWyI8/tGpzJ3WdrdBokI4/wY=;
X-ME-Sender: <xms:kCIca6En6SPCkc2ursMSM6H40SO_JE3Xh5dm3_BQDsy2sCj2k6loXA>
    <xme:kCIca2JZ28UYdFzxsBzT8x3VEVCslhHyCcYWDjhUybGW_sfOVI7fr_bDscxGHAaux
    lvxnPVkZLn8toZb1oRtPeCpbHrGlazeZX6FYCCvqNQAZn8Dqh3f4Nip>
X-ME-Proxy-Cause: dmFkZTF+55qbNS0N/yHIns4G0lMfnY/3w2FnZ+Vbk2Uz41HAAznfF2u5ATEf4CgutkytqQ
    ickJqZXqnEEe7P4y+pTMtPVBMaJxO0lJdiMBljP5mwVSx/JhqodU7PJ8b30MXGhyqAgImD
    7vAyVPhNKk0wJ2U9tBAZEyN1vdFcA6Xk+0yMCHsyUZxg6P8ma8Xck06wGPrsky7ci37M6A
    AtbTvxzXOF4PdX8KKpKKia0xNpNg5SI2Z9/tYSJB9Lc8Ve6oYvVV8rj0VXG9LN6c5M0XKv
    V/oab1q3ULYjVwGM+gZ5tC1/Zc1kKLhNjen3VOSkF9z43uWEay5GIp9/POnJtDWIuCtcIz
    fHswMlwXqHMaYFl1WLhda7ho3e92Bz8VzEh8H6OtTELssTuGiRVIICNSCYA2lTpZYM1yFW
    QkfxV16mSPM1WJUSkHuoDxnU+uPV06t4YYyw9LptmGzg/6Y4DOedIapAR0SOa8ycIPwLGS
    sGhdShmmB39Nd0H9Hgvi6sHhLGyPI4/4KEVlvPZTwHZbit98n7XGWiK9fPCQEdtEbdCZXX
    rWoI8nSStKYFwYCCi77GsDXckuGxiaabujowNekd++5L1nOGWxTSZ4cal5Rvdr0BnThmQb
    SM5QlaQA30q/1Y6OmYM1n7Dlq0ix2x9TBr9mQ+ZkWfD302iT/tIbPM4k0wKw
X-ME-Proxy: <xmx:kCIca9GCZgxq_BhYb2CtvWCxpYPUexWDoV27AKojOKhDPypEBA5jBg>
    <xmx:kCIca3NsKjrYDz4eCBWLzBmsDZTXdvA4pl6M3aPTj-bmnKz5304N5g>
    <xmx:kCIca8uPr-3IWVIf1He_kVHeeBpuut_jF5wPn-Slz1306_wb_-nfeA>
    <xmx:kCIca1Jrt5TApXfnJa1jyBYXVa0FMPLf-gnLgBJ05zWz8jWsW1tO5A>
    <xmx:kCIcaz5A4dSDhCUoZh6QDc-PmBtq8Mqd5HbKRtO0p6WFeBE5hFUshi11>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id E9F44B6006E; Fri, 11 Dec 2026 11:19:27 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AEW-PY8GiuFN
Date: Fri, 11 Dec 2026 11:19:07 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Alexei Starovoitov" <ast@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>,
 "Mykyta Yatsenko" <yatsenko@meta.com>,
 "Shakeel Butt" <shakeel.butt@linux.dev>,
 "Christoph Hellwig" <hch@infradead.org>,
 "Matthew Wilcox" <willy@infradead.org>,
 "Darrick J. Wong" <djwong@kernel.org>,
 "Christian Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>,
 "Shuah Khan" <shuah@kernel.org>, bpf@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261210-b4-bpf-file-readahead-v1-0-16e5cdd35dfd@bacik.io>
Subject: [PATCH bpf-next 0/2] bpf: add a kfunc that starts readahead
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hello,

I want systing [1] to run without root.  It can't open the programs of
other users then, so it has to read their symbols from BPF, with
bpf_dynptr_from_file().  If a sleepable program does that, it waits for
the file system under rcu_read_lock_trace(), and everybody who wants to
detach a kprobe waits with it.  If the file is on FUSE and the server
doesn't answer, that's forever.

The program can also create the dynptr under bpf_rcu_read_lock().  Then it
only reads what's in the page cache, so it never waits, but with a cold
cache we only had symbols for about 30% of the user space frames.

So add bpf_file_readahead(), which has a worker start readahead, just like
readahead(2), and let the program try again later.  With this we have
symbols for 98% of the frames.

IOCB_NOWAIT would be simpler, but it doesn't guarantee that we never wait
[2], and FUSE doesn't support it.  A bpf_wq doesn't help either, because
its callback runs under rcu_read_lock_trace() as well.

The file_reader selftests pass on ext4 and xfs.

[1] https://github.com/josefbacik/systing
[2] https://lore.kernel.org/all/aRxunCkc4VomEUdo@infradead.org/

This is against bpf-next.  Thanks,

Josef

---
Josef Bacik (2):
      bpf: add bpf_file_readahead()
      selftests/bpf: test bpf_file_readahead()

 kernel/bpf/helpers.c                               | 190 +++++++++++++++++++++
 .../testing/selftests/bpf/prog_tests/file_reader.c | 169 ++++++++++++++++++
 tools/testing/selftests/bpf/progs/file_reader.c    |  63 +++++++
 .../testing/selftests/bpf/progs/file_reader_fail.c |  39 +++++
 4 files changed, 461 insertions(+)
---
base-commit: b44c1fbc3808f72bebf59bad1cc1a00594b7d715
change-id: 20261210-b4-bpf-file-readahead-6fa464647987
