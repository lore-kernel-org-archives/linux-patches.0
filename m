Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435792;
	b=C/KxJoltDX8iTX7w5Gu1jYWCvFkgCL3/qEO5W5fx75zf/nA0RobGj1Or/sVczwLrjRmC
	 anfHRpeCPqKB6LeSwV2sPsYlI6sZ2BpIm33aSRVu2s4MoEojg7FC1MqR1cG6GYQhE97Ro
	 czDiKx2x1BzbjpJBktW0DbibWm7Jl551WZFNFShUP/z5SSQUwNjyN2GFmtzY8iSJr3KkD
	 cGUMs3ppYKaupR4P+l/bbZOiJNmvOUrediR7ZRzkmEgRGoOLZcvCLIKFQsaiN18N2Er1a
	 2+XvGPggwkdPKFH15xCP9AkvvBW5ddVrLk7qS2JuU29Gr4v+fu5cvB96HBTunGwBUuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435792;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=weH9Pk2YNVkn0sYInRN+KJPiFCwYcAqE/mXcT4yL+EE=;
	b=3FXjmx5CpPdX7Ws/6ueOxItEiSLq4V3pkyvZhGqS4HmjF+M0YG2jHQ44E6mdV/W/8CgQ
	 CEk03ZqrDyudaHt3PhTreupCD+lX9vouOD5g202AxiNhytnKQqqkIKsh/J1pezFf5wx2f
	 svLSBQ82fG4ngoIQSx12ajItkq5xjW/CSmSny0ruJ7FvxYZIS4W5w+Pny0MqJcPA5AAMT
	 ydAmCNydeO5xeuW77zEfwBFO3Rz/bTOGIKIjxdVKt8AdolfYYZMKevRVrfoFZAr89Mwa7
	 HgbdSCp1DGqXCBXs16B4ZZNOCtKgqQAB80WT6ObcwgQPwqevrTkHNl0/jdDJmWMarmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DwO7EIxf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD34606A320;
	Wed, 16 Dec 2026 15:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DwO7EIxf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA02B1F00936;
	Wed, 16 Dec 2026 15:43:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435792;
	bh=weH9Pk2YNVkn0sYInRN+KJPiFCwYcAqE/mXcT4yL+EE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DwO7EIxf5tFOZBKSHLDs32XgvsgwFn4XE8LloeHZmtBc2umlexhenGUs1h97T1FMK
	 hRRlZ1ViGxsKYNEtzfROMt0+5UoQ1JGOhFuhbmdJgXI7I2NwlAXrG9Z/jicoDY3XSk
	 ouvI6M/FM/B+xX6HkntbOmMhC2eZI5QjL2vZRvIA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Subject: [PATCH 7.3 0818/1124] PCI/sysfs: Fix pci_write_legacy_io() lockdown checking
Date: Wed, 16 Dec 2026 15:49:19 +0100
Message-ID: <20261216145403.320055410@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Krzysztof Wilczyński <kwilczynski@kernel.org>

commit b788bedeca21f1566725849096fee77164c8db51 upstream.

Comparing the posting with the commit:

  https://patch.msgid.link/20260720211541.1509744-1-kwilczynski@kernel.org
  https://git.kernel.org/linus/747b9bbbbdfd

it's obvious that the hunks of 747b9bbbbdfd ("PCI/sysfs: Add lockdown
checks to legacy I/O and memory handlers") got applied to the wrong
functions.

This resulted in this warning:

  Attribute legacy_io: Invalid permissions 0157777

and legacy I/O accesses would succeed when they should not.

Move the security_locked_down() check from __pci_legacy_is_visible() to
pci_write_legacy_io() so writes to legacy I/O ports fail while the kernel
is locked down and sysfs creates only the applicable legacy attributes with
mode 0600.

Fixes: 747b9bbbbdfd ("PCI/sysfs: Add lockdown checks to legacy I/O and memory handlers")
Reported-by: Jiri Slaby <jirislaby@kernel.org>
Closes: https://lore.kernel.org/all/8a8fc5b8-cccf-4849-a0f4-b7878f1de511@kernel.org/
Signed-off-by: Krzysztof Wilczyński <kwilczynski@kernel.org>
[bhelgaas: trim commit log]
Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261209190745.3877408-1-kwilczynski@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pci/pci-sysfs.c |   10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

--- a/drivers/pci/pci-sysfs.c
+++ b/drivers/pci/pci-sysfs.c
@@ -954,6 +954,11 @@ static ssize_t pci_write_legacy_io(struc
 {
 	struct pci_bus *bus = to_pci_bus(kobj_to_dev(kobj));
 	u32 val;
+	int ret;
+
+	ret = security_locked_down(LOCKDOWN_PCI_ACCESS);
+	if (ret)
+		return ret;
 
 	/* Only support 1, 2 or 4 byte accesses. */
 	switch (count) {
@@ -1035,11 +1040,6 @@ static inline umode_t __pci_legacy_is_vi
 					      bool sparse)
 {
 	struct pci_bus *bus = to_pci_bus(kobj_to_dev(kobj));
-	int ret;
-
-	ret = security_locked_down(LOCKDOWN_PCI_ACCESS);
-	if (ret)
-		return ret;
 
 	if (pci_legacy_has_sparse(bus, type) != sparse)
 		return 0;


