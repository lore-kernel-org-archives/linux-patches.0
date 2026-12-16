Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440020;
	b=StFtxpGZVheDPj34PHRCUrp7jO5sVTKv2iyS5VCHD35CQe9XVCv7jQ57InV81vi21KLi
	 /zRBB0VRO3DUteRt43DpBw22irZm9I1Q01PMH2rBvfmySRFA2PBpeWkq++9V5PKi2wlX7
	 0KKFad4JFfWDY8Qf3jpgW0yYYSfDt+P5OcU7gOmE/0RjbsEfrnMg0OJxgXeoQCNXH1ri0
	 p+74gcIo0cQQeHjwphzrhwN7olkOdNALYKC41UVWmgN8EdFHcBpHjTIeqJOI2gMMGttdz
	 1wEnMxSVW20TTWFVeMhplr+OEsr0kwhTcAnomFAa98YHihUP5d/r3sog7Kv7pLeRP2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440020;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UqA39WF/Wx/0S40JMZ8LDN4w8qCJe8U4Wc6TBr0LnMg=;
	b=ru+SF3gZMpMjbNo4E65rE7y9GsSw0jH52welPXuAiBozwUwLhwOQF/dsBuIJqJvABHfo
	 FAJqUCUK3zT9/4U93nxQaNx7ndCrHHvdiI5bytdg+EhKenzFgpddoFx0YohRXDoFCdbif
	 u6lXr0J438nkZPYIqhVEwoWOHb3YmE89A9eHT5NtR0RBvXx4vs6Bya+SGNjAp7s5D28+Q
	 AOGgf5OYUjnhAv1M/5v/WCU7EaLsvvfi7S/XvaLYCe3OsPnn0Gz/+nwsK3GsTF3fN/Abu
	 MFttr/yYEfQngghX6wSUJu1jRtii+pn7QDxrh2idrR64HH00fiv4dmiifXdxuNnLdYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NbHzSUAJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C687606A31D;
	Wed, 16 Dec 2026 16:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NbHzSUAJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A6521F01562;
	Wed, 16 Dec 2026 16:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440019;
	bh=UqA39WF/Wx/0S40JMZ8LDN4w8qCJe8U4Wc6TBr0LnMg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NbHzSUAJ+Z+aTM6g+JGgcRfdsxByCER36KOME81Af/Ecapb/r8aUHZLqLYkX0xpO7
	 ITwshoFIznJ4DwqTqapih/lE+7oec2wdesL4IZftmM1+/IvuKld8TY4OMISIQoBDbs
	 w4tI6YZBmTNuSa1gMGqrMVaNKeJp+adG5zZAB8QM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 904/986] wifi: iwlwifi: mvm: dont send LARI_CONFIG_CHANGE to old FW
Date: Wed, 16 Dec 2026 15:52:43 +0100
Message-ID: <20261216145350.638429372@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

[ Upstream commit b1d515352b88395fa7401468e1a60087d55359ff ]

Lari is not supported by 7260. The firmware doesn't understand this
command and crashes with BAD_COMMAND.
Devices 7260 / 3160 and 7265 that use -17.ucode are affected.
Don't sent it to firmwares that are too old to support this command.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222030
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Link: https://patch.msgid.link/20260930122439.a23d894e48dc.I245ab48bfddddf51e5f2bd4dad7fb316f27b93f5@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
[ sashal: Adjusted context due to missing LARI_CONFIG_EXTENSION support. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/wireless/intel/iwlwifi/mvm/fw.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
@@ -1338,6 +1338,9 @@ static void iwl_mvm_lari_cfg(struct iwl_
 	size_t cmd_size;
 	int ret;
 
+	if (mvm->fw->ucode_ver < 26)
+		return;
+
 	ret = iwl_mvm_fill_lari_config(&mvm->fwrt, &cmd, &cmd_size);
 	if (!ret) {
 		ret = iwl_mvm_send_cmd_pdu(mvm,


