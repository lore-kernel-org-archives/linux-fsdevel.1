Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930922;
	b=GoYdQ8fByTb4dq3xhnAc3oOwMyNZeY5NdkCFgsKUuXcBY7+xwU+BfkR50NsG9/qAuWZj
	 Hu0tonMxETPHxm5P21fMunt/FmMmSwu0esXKBd4vB8aSAL8mL10Lcb801CPTle/XYGKOQ
	 Mx+H8LVzmvgEnBs585L+ZR+MS1AbanNHzl3mjVKS9A86paqqgS3mu5+8yknUw9LSbJN2U
	 Wuf4twZqFY3bDu4xGtlTSxHRy9DV3Yy7Mv1P1VNhGEMcu4ovqSmvJTbOOqiEC/yrJqcGM
	 6Sxvc3DH7xluaEYrW0Lubr5xhuuyYWScVQm79+/fJnQ+TyrFdlYXXWd5dNn7PnAAC/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=20MiRYg6iRCuTkiNHncQJ38RD1e3P9Wi4jaddTOXre0=;
	b=3bQHrXsIro9Oepc8VOFK6Ko4Vt3/grFtzhbCgd+o9gYNLTNEhjuMxpk2Vj1gwCVciRj1
	 9kFDJoy+M2IMICS9W7jvEDkR/MOOoomqGak5rqJIEOrQ2girW3MMBoedF3vnwz5ikXYRv
	 FQyTJe8kymdTpxmllcWWargCGj6non3CgBox7QaKD0jg5jEb37Dy1p6dMRwWWRMyYaglr
	 Zguohv8w0s9H1tc25oGmt+0ggfXbGzovZ2onOnltLsq1QzX9Or4gMkE/mVWqaTGE92gb0
	 WfIOu/AMRez3Q0au+b0kNWhf3Ri3oOkAcLc6g8VChBZVnu5Zbk2IUj1BML0E0ekm41Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtZmAFdG;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B25606A68C
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 19:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B25606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtZmAFdG
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71ad099391dso91769eaf.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 11:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930921; x=1797535721; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=20MiRYg6iRCuTkiNHncQJ38RD1e3P9Wi4jaddTOXre0=;
        b=VtZmAFdGSSmZSa9zU0Wb5O37hUO4zNNt1SkDDZeRPEn32hZnYLWVtzJ+UJGrlg7im+
         LtpyxFVZi+QLeQyPG+2XAPQZUxLALGaIdqHrMV/wL2+Iq14awib25ixoT1nYFSlN0DKK
         w+auv1jen7aHN6WUFAeltqLGOteWoWZnywmKW83MuQ3cwrhMy/9RhUAYLqvZ5qkrvAgM
         daQOn5uNnypqYBd7imuN4td8Jx7vEAUQngNrBs4nt9q0zUd2huMXFvfhabBhCrSGEghv
         jzujv/AtbTvkOFrstpZvNy/dsmbxK9w/5aoHc4dD0IHxwjtN4Rq1CGqflCK/eV+3OS4Q
         k99A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930921; x=1797535721;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=20MiRYg6iRCuTkiNHncQJ38RD1e3P9Wi4jaddTOXre0=;
        b=S9bUJlhGmn9L1kWwjO6Kt9/RlsOLx9qLJXHJ+XVETlFIfDb7+cVZSqje6iGO2EwTcs
         tx5KpVvbRuenVGDPyXqzUrd6g2wOq88JVZGv1jZgHt2gx8SP3z0ehIojIcoap92aIHTO
         CEkc5f8FAZN1yofanJ7F958qHWWqF3lFTAM/wXISBo4dPbG4FE4ELXNnFSYEe/0/X4v5
         nQEXA5NY/QpXAxFKXrGpnPpviKZWAkHNL0Dcfj+4w0wC2j2hS/eSu8UCE0GmkJbMbpP2
         BcaiRysGt+h5gPFA+EHfstWJEfOtedsJ+8wJvpZ8QgevufyvPZzlWUiEfBJ81fSjrhpO
         egEg==
X-Forwarded-Encrypted: i=1; AL+hErHMdnub+xtQrOoh1EWTe9lT4jomS+zEy+TGh7osbWPaNsu9xH5gJJAiIuEFoLw5gzbEhSPKaf83Djsi1vmE@vger.kernel.org
X-Gm-Message-State: APuU4Z8rtZa6OyJQ+syKtRqzv3cUsBgZA0R6RgqgjgSK5uPw7+xPPXp4
	3xMfgTXTgk84yVyrL1jmm7TdO2Yokt/eiXK9QlAVJW2ThY44HdToea/x
X-Gm-Gg: AZFdTZcNMXeU0f3bBq83qZL9MPS+hV49KUHgumXcor3YmJHhFhzi8NMrLQp3kmZ30KJ
	r2jT2MukTemE5O+2282VzzePiz2uEthiDOoROjI5gKnuNK9gR6SkwULcBNffJQuTrHV3+WO4Jzn
	MKiGvzq61jAJgvrAu6Iv8ZBVRb4wqpi4d4Dn/oPrvX8ExDh29G9Op67c3L/lA+RkdA/meF9J2Z7
	T/o7UzUkMrBLELbkEW9oVuklLZL2PPyizP3g1fx8heUSGYesGLIet3858Hh5dPZiTf0zgpZjxB3
	Q6TUcjFfVgF79l7wfFSt22ppgtrZ3Z/C2qiYvkd5Zrdzc+bJfIaTibsNCicDeODpqDWmzsPrsJ/
	nvS7bcGWpJB9vmRcY5+i+G+BOjs3tw3u1J8bTuuNQ8xuVUPnlu/F0L2W07arhgtA8RG1xxaNOco
	pC+PKA1Jkpn2re3hnEAPOpxwSSO6WvQnlA1ONtYX+dqtT2JRZQ5riMiG9PFFHgKArmEXSG6E5DJ
	l3kkTC8YjAqAX7ThPxFWQzYG/UYKEc2sYA3kvvcia+OZArBXdg8sAhMvmCW54n+uKcDJ+3mijdO
	gguinUkMNhqk4CeWnfPisqNjvTHy5HkEBW8Q8QI8REcqvoF6/Uu8Xq6YiYNjxmN4Y+V3WkhU9EE
	SQaDxysszCtfZuKAhbBT5G1cleAF25GdyvtLLQgjujJriCQKDaeeYoBSSvuZ6R4FMST4dMllSbY
	UmuGtRShFfGyJgVyz/lS3srdtt62V5whlpcyFuzD7lugNlyN1vWB1c3eFgKe4J0SHgkPgx9oLEI
	LFo
X-Received: by 2002:a05:6820:c2ca:20b0:716:cf77:fa7d with SMTP id 006d021491bc7-71c29bf76ebmr3886325eaf.43.1796930920661;
        Thu, 10 Dec 2026 11:28:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v2 0/8] serial: add atomic framed transmit with 8250 DMA
 and io_uring
Date: Thu, 10 Dec 2026 12:28:30 -0700
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ7CIBREr9Kw9htALcSV9zBdUPi235TWADY1T
 e8u1L3JbF4y82ZlEQNhZNdqZQFnijSNGeShYrY3Y4dALjOTXNZcSwHx3XpKUGZmgEcwHh2kBWY
 BGvWplVJJYWuWBa+AD1p2+b35cV4/0aZiLI2eYprCZ3+fRentR0Jy/e8ohwNXVqnL2bUO8dZ5Q
 8PRTp4127Z9AWc8eyrWAAAA
X-Change-ID: 20260821-submit-serial-framed-tx-v1-8e83b22721c6
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Some UART protocols use idle time on the wire to delimit frames. They
need each frame to be contiguous, and the idle interval must start only
after the last stop bit has left the transmitter. Ordinary TTY writes
can be split across driver refills; tcdrain() does not reserve the port
through the following delay.

TIOCGSERMSGCAPS reports the port's limits. TIOCSERWRITEMSG submits an
ordered array of opaque frames, either as an ioctl or as the cmd_op of
IORING_OP_URING_CMD. Each frame requests a guard after physical TX empty
and can also specify a minimum interval from its start to its boundary.
Serial core copies all input before acquiring the writer lock, drains
older output, and holds the port through the final boundary. Progress
counts complete frames and their payload bytes.

Standard DesignWare ports opt in. The 8250 implementation can prefill a
FIFO or submit a whole frame in one DMA descriptor. Frame data sits
after the TTY FIFO in the same TX allocation, so echo can queue without
changing a frame in flight. Software RS-485 direction changes bracket
each frame when supported. The io_uring path uses unbound workers for
blocking TTY commands. Applications using TOSTOP must use the
synchronous ioctl so job control runs in the calling process.

For Modbus RTU, for example, userspace supplies the ADU including its
CRC as one frame and requests t3.5 as its guard. A related earlier
discussion considered a global inter-character delay [0].

[0] https://lore.kernel.org/linux-serial/200802181336.26328.rgetz@blackfin.uclinux.org/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Drop the explicit UAPI version fields. Use reserved fields and flags
  for compatible extensions. Limit a message to 64 transfers and 4 KiB
  of payload, and cap its execution deadline at two seconds.
- Require write access on both submission paths, copy input before
  locking, and validate the active hardware limit before taking ownership.
- Reserve time for each frame using its FIFO or DMA timing reference
  and the RS-485 direction delays. Count only complete boundaries.
- Synchronize flushed ordinary DMA before releasing RS-485 direction
  and timing the first guard. Restore ordinary TX service if the handoff
  is interrupted. Keep ordinary and framed DMA states separate.
- Allow unbound workers for device commands, preserve the worker class
  across links, and restrict async serial writes to TOSTOP-clear TTYs.
- Link to v1: https://patch.msgid.link/20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com

---
James Hilliard (8):
      uapi: serial: define framed transmit message ioctls
      serial: core: add atomic framed transmit execution
      serial: 8250: implement contiguous framed transmit
      serial: 8250_dw: enable framed transmit on standard ports
      serial: 8250: transmit complete frames with DMA
      tty: forward io_uring commands to drivers
      io_uring: allow device commands to use unbound workers
      serial: core: submit framed messages with io_uring

 arch/alpha/include/uapi/asm/ioctls.h   |   2 +
 arch/mips/include/uapi/asm/ioctls.h    |   2 +
 arch/parisc/include/uapi/asm/ioctls.h  |   2 +
 arch/powerpc/include/uapi/asm/ioctls.h |   2 +
 arch/sh/include/uapi/asm/ioctls.h      |   2 +
 arch/sparc/include/uapi/asm/ioctls.h   |   2 +
 arch/xtensa/include/uapi/asm/ioctls.h  |   2 +
 drivers/tty/serial/8250/8250.h         |  20 +-
 drivers/tty/serial/8250/8250_core.c    |  29 +-
 drivers/tty/serial/8250/8250_dma.c     | 126 +++++-
 drivers/tty/serial/8250/8250_dw.c      |   7 +-
 drivers/tty/serial/8250/8250_port.c    | 178 ++++++++-
 drivers/tty/serial/serial_core.c       | 708 +++++++++++++++++++++++++++++++--
 drivers/tty/tty.h                      |   3 -
 drivers/tty/tty_io.c                   |  45 +++
 include/linux/fs.h                     |   2 +
 include/linux/serial_core.h            |  75 ++++
 include/linux/tty.h                    |   3 +
 include/linux/tty_driver.h             |  15 +
 include/uapi/asm-generic/ioctls.h      |   2 +
 include/uapi/linux/serial.h            |  49 +++
 io_uring/io-wq.c                       |  15 +-
 io_uring/io_uring.c                    |  58 ++-
 io_uring/io_uring.h                    |   3 +-
 24 files changed, 1287 insertions(+), 65 deletions(-)
---
base-commit: 0fc23d8d9db8e31249755a7954546703ae22b870
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20260821-submit-serial-framed-tx-v1-8e83b22721c6

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

