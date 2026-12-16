Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433574;
	b=iJyeOhZJf9EnfVCQS5ztwf6w7y5wlSS/KgODT8n0mgYIjdNVd4U/5iVopMrz4d/blNCi
	 LrQMYpUstvpPMzZvNXpmZNZL0OgdTeLFIWGJ9kRWiiHOQi3I7+j2QN3HFEdJDbMwXZ6zr
	 opn6Z4djt6jhdnFThFLNjBpdiU+AcTsMqJDkWOCCdTAESlEAZ/NWssZEWgVQdZ+AMIORs
	 PoFlqaS9DUFAVykSwp2x5Wd/HsZseeZWd/Ova9fllds/Yd7VHnks1C2ksxxEC++a72zwn
	 JIUQ6WGG+VN0I0x9wH/Jckr1mxTgAZ6t/ZNT1ldE2T1aeGCBHmm+k7xewMlhfHWCklQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433574;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1SFxJtz1PzPnlI2yy1xeFr/dNtCqk0egt/UP2WWOfGI=;
	b=nLam8eI6Ct6b4xR/1qL14BZmISMxT8WGY92JShmiOx6LvcL4ZE7pGmsN+r99ILwqH0R3
	 vbnkkxFxiAIm7mkn+JVFtJ+EFpmPu+IIbaxT1gqAiN1FBfrWkrgnXxKW/Qm3146nNNLaD
	 a/BRdx6Kn4VF6HDEuO0xs8Ep4sWeP6GMVSO+bWlMVSJlXrFb68KNUaXyzqyQ5XWFnZI7w
	 PBvV1o4J5bwgO+zcDcIn4kZozrt29zgUBB5Boo1+6coNOWABowZs0haev9QckAH8ezyzN
	 GK19wqcgxO8l+smLR4fLDG+zLNq26KVUr74ccOL9xkMQZf4Mr5tUJo8lWvE1B3j1mtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YZRAOpUE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C1B4606A31D;
	Wed, 16 Dec 2026 15:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YZRAOpUE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7180D1F00936;
	Wed, 16 Dec 2026 15:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433574;
	bh=1SFxJtz1PzPnlI2yy1xeFr/dNtCqk0egt/UP2WWOfGI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YZRAOpUE5uGJtHnZBn3fO8kvdMC0OEoh+pr9DuKYyXx2sh69uV/NtJNuXAee+A+1o
	 yvZlGDgwsl8ryz1CUtNtO+Hpla4ToUE4U4WlY5eZGZHpx6wvW6Q2qL64LAizk8J9XE
	 nPDLhL4jyhuNQgzBP2U3uSGis4/W5cDzJdLbhC00=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0254/1124] Bluetooth: btintel_pcie: Fix SCP DBGC base address
Date: Wed, 16 Dec 2026 15:39:55 +0100
Message-ID: <20261216145348.841649128@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>

[ Upstream commit 1752a2c40059f845123946e01646b8a1798eeea4 ]

BTINTEL_PCIE_DBGC_BASE_ADDR_SCP was entered as 0xf0d5d500 by mistake
when the define was added. The base of the SCP debug controller is
0xf0d5d400, as documented in the Intel SCP SAS document, so the value
is one register row too high. The status and wrap-around registers
derived from it at offsets 0x1C and 0x2C therefore point at the wrong
addresses, and the debug buffer status and wrap-around state read while
dumping SCP debug traces are incorrect.

Use 0xf0d5d400 so that the derived offsets land on the intended
registers.

Tested on an SCP platform by triggering a firmware exception and
collecting the resulting devcoredump. With the corrected base address,
the debug buffer status and wrap-around registers read back valid
values and the DRAM monitor buffers in the dump are decoded correctly;
with the old address they are read from the wrong registers.

Fixes: e43b33bf8d67 ("Bluetooth: btintel_pcie: Load IOSF debug regs by controller variant")
Signed-off-by: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/bluetooth/btintel_pcie.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btintel_pcie.h b/drivers/bluetooth/btintel_pcie.h
index a7573b377a3ef..81214f723372b 100644
--- a/drivers/bluetooth/btintel_pcie.h
+++ b/drivers/bluetooth/btintel_pcie.h
@@ -72,7 +72,7 @@
 #define BTINTEL_PCIE_DBGC_CUR_DBGBUFF_STATUS		(BTINTEL_PCIE_DBGC_BASE_ADDR + 0x1C)
 #define BTINTEL_PCIE_DBGC_DBGBUFF_WRAP_ARND		(BTINTEL_PCIE_DBGC_BASE_ADDR + 0x2C)
 
-#define BTINTEL_PCIE_DBGC_BASE_ADDR_SCP			(0xf0d5d500)
+#define BTINTEL_PCIE_DBGC_BASE_ADDR_SCP			(0xf0d5d400)
 #define BTINTEL_PCIE_DBGC_CUR_DBGBUFF_STATUS_SCP	(BTINTEL_PCIE_DBGC_BASE_ADDR_SCP + 0x1C)
 #define BTINTEL_PCIE_DBGC_DBGBUFF_WRAP_ARND_SCP		(BTINTEL_PCIE_DBGC_BASE_ADDR_SCP + 0x2C)
 
-- 
2.53.0



