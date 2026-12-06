Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576984;
	b=jmuRceckGb9pyHbnY448F38ULgutWMqSpZt0m9JXcUXiI8Bd5Utxzx+ewxLtuyGyABkl
	 8i/xT7dWw+OUwfDa3O+TEfnLQespzQ2BLkdvNTDj/8Ax4QqxWaMkh/wX63RrbfEtwQ5Qy
	 UWtwYYdss6jP9wkfkvDK93YY4GAeGkUxIB/8TJwfg/N6DIM7IDx8BpBgKuCeARJfx72gA
	 njw39XRu7UlC7Ejpb5OCkeDXn+mtQMXoTNA4JA6Te8rpRUZN/MHUQj78j1JkVtVf+qeZQ
	 9c3zG0QCAzEip1T18a9v7HCETFCbVwUXZgmIPpSipqTOEk95CQEwbJ+AA9Xz9yqQgxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576984;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=+xLKjiXqF/w4dhhsfk3hu58oGHI83WnKpkmK6D/ECpY=;
	b=wTN/L0hb0IAunHXw1tcqWLGgiP1PpjW57mXUEAJuhhrudupjJL6SxwhUbn047u57fedm
	 HM23//QRcGBPQ2+VNHaa+k5jn0yppV0hxT2b1lCs8snqi10t8Ftjcidtqgmr4QPUzOkVE
	 HsQIUSTqamcUYuQZCEiuyi6kdcyFnI6vSXrhQir8rN3ADH7ETK4pK3pm2Ftg52MyrLcvU
	 w6ew3RhmHtu9gwvH4G/KCL0w6NVxzVmFxM+WxAST1kBJbmRWqustRzCYv4bfKnJjyX+7p
	 DomUKXrcly/0Y5jX8uXUJnMU4Z2zDPn+0xwcPVJXwah4Cf8HbV/V/D4JcJ4nxUmlfQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ciUlBk7V;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D42D606A31F;
	Sun,  6 Dec 2026 17:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D42D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ciUlBk7V
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jjBYB0skwz8tPj;
	Sun, 06 Dec 2026 18:09:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796576974;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=+xLKjiXqF/w4dhhsfk3hu58oGHI83WnKpkmK6D/ECpY=;
	b=ciUlBk7VvUo/XreU1A9m32gfvaEtpNYLemjwa1fPsCNsln86t8iYKzuUjfbwwYCB0ouscb
	vSnSDySfkkSi5+DohktXaVS2SoNwjDAg7CloGD3rCTcHAgkTtWsU7QUYRJ/0bWwmcB2BYq
	09WdL8aWK/tYN/CfpmIqV6sVaH+AzB872dZEolh1vhvVxp1WaacBWC9ChMz2Ls6FCcByU2
	mo47bc0sdudptfo7r70ew+O2WnCZ6wyt1Nr3vwMiDr7rpMLjgcwlSuZu1xwodDZ+lzbizr
	NP00RzHx39g7uHV5tBrpZrp50RDaYFZGW8Sv8/FWinFfktprq4YmjXoGZLH7mA==
From: Maurice Hieronymus <mhi@mailbox.org>
Subject: [PATCH v2 0/4] rust: fs: make file::Offset a new type
Date: Sun, 06 Dec 2026 18:09:26 +0100
Message-Id: <20261206-file-offset-v2-0-dc74a8351f3d@mailbox.org>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqAIBAFwKss7zuhNlPwKtFH1FoLYaERQXT3o
 DnAPCiSVQoCPchyadE9IRBXhGkd0yJGZwQC1+warp2JuonZYyxyGj93zlvHbFuLinBkiXr/Wz+
 87wdQqM5kXQAAAA==
X-Change-ID: 20261206-file-offset-7d5674622434
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Abdiel Janulgue <abdiel.janulgue@gmail.com>, 
 Robin Murphy <robin.murphy@arm.com>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 Arnd Bergmann <arnd@arndb.de>
Cc: driver-core@lists.linux.dev, rust-for-linux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, Maurice Hieronymus <mhi@mailbox.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796576970; l=2124;
 i=mhi@mailbox.org; s=20260525; h=from:subject:message-id;
 bh=gOXny7aoFGPUry2maLATTppmzcF59EjN4V/1LjDSC3s=;
 b=LAonYK2hGiSWgnZFyMeWleVXcX7AjPuX/ALtnR6QcbA25Igw//NsbD9qFq5rC/VGU4hEPar1s
 AfidzM6nTIpDCH8mVf8cUMss+ZuAVve/IXqt7gl0t4e4FFyYbK7OhRD
X-Developer-Key: i=mhi@mailbox.org; a=ed25519;
 pk=AHlEkGG3hpXZHntlEzF42Ip/LFyXWOgsNUvaHqAnV80=
X-MBO-RS-META: xz441ikxi5kcm3az4typppij3yhqdnnr
X-MBO-RS-ID: 7be543eee9456facfa2

Replace the file::Offset type alias for loff_t with a transparent new
type, and use it in Kiocb::ki_pos(), Kiocb::ki_pos_mut() and
IovIterDest::simple_read_from_buffer().

Compared to a type alias, a new type allows for more fine grained
control over the operations that (semantically) make sense for a file
offset.

This is Danilo's series from last year [1], which I'm picking up with
his OK [2]. It came up again in the Rust VFIO PCI review, where the
file position type should be built on file::Offset [3].

Christian asked about the base of v1; this version is based on
v7.4-rc5. Given the VFS changes, I'd assume this goes through the VFS
tree, but I'm happy to follow whatever the maintainers prefer.

Changes in v2:
- Rebase onto v7.4-rc5.
- Convert the new file::Offset user in rust/kernel/dma.rs.
- Add missing #[inline] to Offset::saturating_add_usize().
- Convert ki_pos() getter in rust/kernel/fs/kiocb.rs.
- Fix subject prefix of the kiocb patch (rust fs: → rust: fs:).

[1] https://lore.kernel.org/all/20251105002346.53119-1-dakr@kernel.org/
[2] https://lore.kernel.org/all/DND6B9O7ZGHY.1SWL0VIRY2ZZU@kernel.org/
[3] https://lore.kernel.org/all/DND68WYGTG91.3CLX14DX1QXDM@mailbox.org/

Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>
---
Danilo Krummrich (3):
      rust: fs: add a new type for file::Offset
      rust: fs: kiocb: take advantage from file::Offset
      rust: iov: take advantage from file::Offset

Maurice Hieronymus (1):
      rust: fs: kiocb: return file::Offset from ki_pos()

 rust/kernel/debugfs/file_ops.rs  |   4 +-
 rust/kernel/dma.rs               |   2 +-
 rust/kernel/fs/file.rs           | 160 ++++++++++++++++++++++++++++++++++++++-
 rust/kernel/fs/kiocb.rs          |  13 ++--
 rust/kernel/iov.rs               |  13 +++-
 rust/kernel/uaccess.rs           |   4 +-
 samples/rust/rust_misc_device.rs |   3 +-
 7 files changed, 180 insertions(+), 19 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261206-file-offset-7d5674622434

Best regards,
-- 
Maurice Hieronymus <mhi@mailbox.org>

