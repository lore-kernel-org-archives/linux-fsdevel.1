Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796455355;
	b=cMovkJOiKJ96jjgzm2NMTvy9xb9vhXrlHB/Qc8Q1mRxNm+NwgAlnMMZ1JrrYEaz+BIPk
	 adNUTQxAJooT91Qil9wlySZcfRxOgS3uml7Aik8DY06JrUhsFyywArSNl9y8CyMux09BU
	 6MNHQli9xIDCwNzIt04sMhwRE4a5JtnGLZGoh/ChjZQGslWsDzalOp58nsuLW7RjGGWjM
	 49icF8K+iyphSgtQI0YUvm2/c3061yeDQdarg8y7aHydSOTIzBWnPpQ+fR1iaHKuo5fqb
	 7kIhuIdGGzfAXOF68wBr8BdENR96JcF3q52PLBPd0n0YLU4UW0+jZzFgQNHq5MUM/ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=aFki/Xs8zc6pjZD8EvDsWIugsdacPqGS/7sb42N44sY=;
	b=o9qDXa5WihvSQow+GlUIiwbyir9Kn9/vCVcQgYeLB2cvLXtU3zLsDRodtm9eKf7u+ir3
	 LMS/istG3sMDAmHaIbH7tI8yTASoCEGP9t/G3Hdo6GKbPrq6VYY/fpDZ7DA7lIPJaP6Nd
	 oeJ+UJA+E3H2N9kBj5UnqmxhCvzOcXmUxA1qe9nNPoPpBCVdxZ6tBf9taxEotsq5HS7fp
	 gqBwWwganJrNPTOnUXtcADyEMQrvz/545V7+O0artf23y3DJaattDt6ZCQyE71cPw4mHd
	 xvj2P1Ud0rGYiPg7sodcqAVgL6ny8yBXQe81fChsqWx+KDR6YACxCD5cz6CkdW81/Pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNEj0tzz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 812FD606A332
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 07:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 812FD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNEj0tzz
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-862b98b2e47so763954a34.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 23:22:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796455354; cv=none;
        d=google.com; s=arc-20260327;
        b=PUaMcyuxhInojUzeQOxpkSoGtQP0TMqFY6hYVzWJkZH/3wVxO20oqvQ2Cby3mOhGT6
         /SgUs6lHgL7O/ZMWG2tr6O5voFFtg/r9AcS66cm8lPe68IUuLueQiNCH7JXIDkDDjg7V
         bNDZBRi1gRL6VzGA8x7JWt2XMOsYZT41uATuDcWk3hNuZ/m3Adkjhzyr2GlJ83sM1mjR
         ztxYvIQBDzdV9LlgurvBPgnitVD4UtVOt+XU2AdAG98jCYt04ojMSOCJZM+bc/RbKdVM
         zQA4XH6TNGG6gYHLYvVXoT15l3PjFbURiypeeqIRXYwjIh55jjeejIEUB+V2CGpWOloq
         nLyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=aFki/Xs8zc6pjZD8EvDsWIugsdacPqGS/7sb42N44sY=;
        fh=hSGx+junJkFFUNYivgOBJxeDBWghETFHfe8HPFQusu8=;
        b=YWNCaXySI4Dn8TDRA4xtQxmCv4sxPKiq5TOiSoxcIODounMecoOuOBVcH0EX+bQRQG
         h5ZayTOh0pfWpmnaONTbc5Ql7P0TDOlpEge0J0uHjoC9sFKK8YZD/+IevgCveAmsz8si
         mOq+FbDpbjktAYA3UdN/TZY/7+B67iDaqGd9eg4/LfIrKS0r3n3K93kloipbRCp6kQy1
         JeRSC2HegzWDA7X1QK+KDv2vtxgilZvZALvKsh63+cx4AY+9IgdwmmV0OIwN6oZTYRWL
         PA8z2on5ajU6rxhVKTv89mBRBH+81sn7iPDpGaX3z+/TGd67HphMwbB5aMc7TkAUN58q
         Ewuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455354; x=1797060154; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aFki/Xs8zc6pjZD8EvDsWIugsdacPqGS/7sb42N44sY=;
        b=aNEj0tzz4P82TDKJObXRcReQIZOXzZb9rV/sHRj64P7iI3/0iDoGdQbuzq+ZNautRK
         jHiZ2LJ7X5BNsz+zRRA+IPd2hUsFphog0r/NZcfTw5dRR8uLAWTdzyP5M/ThdMk5bbwr
         3CEgAjPN/18Pptv8JFNShpub7ho/mBPA0hV26ycZU9lBjCYfcFCwLBgJ0+Mr4wEx4ah7
         hPLhosbYxk5mONvdFeuAPR1tV1GV5ybXpzeOxoXZyVBFzp4RxRukwO0AVCHnDlLaqOUg
         WhGgAqFivdUzzq1qlyFUx6OUOZ23s263MnR6ySSlLa2WzFqbdG6yH/BabRvahTUElv1R
         kfQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455354; x=1797060154;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aFki/Xs8zc6pjZD8EvDsWIugsdacPqGS/7sb42N44sY=;
        b=oXBHurRtahQAaKSQ0rmOgpoUaOALdAt4xM2zxaLs/cZOAeR029XZwhF6dnkwlsWC4n
         FPhKmyRs6aip+AAQUunC6XHX5q+JWMu4Gx5KH8uDDoNYvISr8K1YZiIYOwwrzSFORO0p
         j+LoyEPTAtxnIdNMR1gAUCGW10iGfsM3qfFPZHsySWiIlL0KVGRKbT3ckjEZ8jeMl29P
         Xi8jbIMd6po8VnR5/D7xS/LFQrJutHjn08IfgLMAbYDxqUzJ00xxNGL7kD1cK68YQ4zI
         Qi6AvzAcKMDhS82HM4PkevxRHy5DSLOCCNl1NaIFrN3aiB6PshsvFUMGFfhXIIPX+6OC
         79iQ==
X-Forwarded-Encrypted: i=1; AL+hErGS68ch9eYv1K5F7izdthO0J0vv/tLPmnwKPtvvcl2hHpe1qBd8+aMjOCzEeVqx8/4Lu04whSbFjGhPDh+L@vger.kernel.org
X-Gm-Message-State: APuU4Z+s8wSiJ/Ny8L7USjAcuo25S/c7ZzO+phs9nnxvceNp9na1O91q
	t54fBW9YNBNkowQ39PZ+Co/OOnNqIKtvxVAiNH8eFPuvThbFMabpsmR7uaxI8Hn2ZX89+kCr1+W
	9um6ihuI0JDjG3Ip9qxsZH2KTSRsj39G3hw==
X-Gm-Gg: AZFdTZeageDbrGL5KJr4DOOrOXeRK2SWa+IX0u7a8Q/gsFlcWkSa9OZcyWLIuxFzFHa
	Ad8rNqXzMScVeu4MGPTxDrV/A0/Cmb0pO3yXptvSzT0153JziDGFOd/HPlRNUZq18LywhO0a2WH
	oR/PbjJ4F66esO5qKkzh7un7eVeh0iKCvrkLVQquKVImL7bAydCWUjwqsgjIeTMFWOX4voz9I4G
	iCPebJb2TrVR84lXxCFAAHOwCExU9T3HecRL6xNMYl3l2Irrc8Iuwf3yQZ6NHZs178US4Krruj6
	UGWkviybjQyb19xIz6084a6Nfwxk/iUKoEDse5X/YCcWz0SAURga/Ega12sjslytusRftSXO6E0
	WCVaUk5WPs0NMDJn41UXZn71NSr5YkcrTZxTmVz9GEd17BDWcgbWV5ozyLXri7c/489nAyCQbSL
	oo2LW1o3Hz3H048pPVNwkCFRKAQSwPNiF5M3WHEmJ8dCZTxBPsXFM8lz5CQVmQsIhfAO+NiC+Dg
	5adYEIcuejTAikvjHzLtxIm/jCAov7OBQvsLqljEZD7IpeeZG3hPShMLUmySqr6UifIKA==
X-Received: by 2002:a05:6820:c0c3:20b0:71a:fb34:af8e with SMTP id
 006d021491bc7-71bf22d0f65mr3190791eaf.75.1796455354348; Fri, 04 Dec 2026
 23:22:34 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Akash Kumar <meakash7902@gmail.com>
Date: Sat, 5 Dec 2026 12:52:23 +0530
X-Gm-Features: Aa3M54rE3n7PNug8bbSTfbThwhfrsdJ6tDOULh0OBny47LNpjcuyyCLV7Yu0_xo
Message-ID: <CAH7bVTvP_-zAk8EqFXmMV5yvgETeoknBL1PQHktLaxvws3yCOQ@mail.gmail.com>
Subject: [LSF/MM/BPF TOPIC] Intake rules for tool-found bug reports
To: lsf-pc@lists.linux-foundation.org
Cc: bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

Fuzzers and AI tools send maintainers bug reports, and a text report
costs a maintainer much the same time to check, as curl's maintainer
describes it. I ask each subsystem to name its rule: require a
reproducer, accept only senders with a track record or vetting, or close
the channel. The rule itself is not new: the kernel's AI-assistants
document asks for a reproducer, and syzbot holds reports without one in
a moderation queue.

I read 25 public policies, maintainer posts and one vendor write-up on
automated and AI-found reports, December 2024 to November 2026; 9
organisations bear directly on the three rules. The kernel's
AI-assistants document says a report without a reproducer may be
ignored. Node.js sets a HackerOne Signal threshold, curl accepted a
tool-found list through a vetted researcher, and curl later ended its
bug bounty.

In a preliminary first pass on syzbot's public fixed and invalid lists,
which cover a window of recent years, closed BPF bugs with a reproducer
were fixed 249 of 250 times, against 55 of 102 without (99.6% against
53.9%). The BPF counts matched on a repeat.

Most of that gap is probably built into syzbot's labels: nearly all
invalid bugs there have no reproducer (47 of 48 in BPF), and the Repro
column shows the final state, not the state at first report. The data
cannot separate the reproducer from the sender, and syzbot is one
sender. A reproducer also leaves duplicates: in one vendor write-up, 133
of 621 proof-of-concept cases were already reported or fixed. The
write-ups are of problems, bans and policies, so I claim no rate.

1. Does your subsystem use one of these rules, and who chose it?
2. Should BPF hold text-only reports in a moderation queue, as syzbot
   does?
3. Would a reproducer rule hide bug classes such as verifier, race or
   JIT bugs?

I ask for about 10 minutes of data, then discussion, in the BPF track
and joint with FS and MM, since syzbot reports go to those lists too. I
can post the script and tables to this thread.
