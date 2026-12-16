Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434944;
	b=guFkcTRgzixQrtkB2XJlAZBWyJBf7HnpoRhdW7VqG6A8VYT60zjaUMuVCRJG3yWmfj/8
	 gweOfVysKxMHqlGpejGzHZKcwSYr/yA7W17clyrGv88jv2CcArq1eGLNdjd1HdgWZCia/
	 /LizshQZnHbtAC/y6FbjAf4adTZ4B67ti6TAvEIG+d0zLulDk3vnRj0eSgWzu2/wJQ/JC
	 grPyGg6RskA9ENNFg8uTY17m96eZ5Pva4BTLeqEOwDEH1GCSQZqz06IISSzO5cs+AKBK1
	 XsTmj9Hoqxmy3mnCQN01zxJI+W0gEXunBk2BS7cMMA2GIQc3xHeflVrq35HlGuHI2mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434944;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ibueuo5ouBBmDEMkICmrDYAvxpMJ0TD2TLxwQNZXCUE=;
	b=xTlVZCMHeIg01cMvSZHQb/FPQO0u4ODZbDnBZUeuCVkWyV799z0Pn9RCQ/13bFUd9qfL
	 SjllKWP/fCWymOF3m0wzspVLiaSVn+709onRcBPzClp/p1NOec0KxHjMrXlcF5ahvU+nX
	 0v9sL62ItHz4UaWiSMOERPybnnEZ7F+Hv3yF2yTFMfnx2Sw3eZTLwxWrd5gsazDeWgjGa
	 9HX5KA0F0WnXPoAujhWlCxa5Oe9vZx6CnKLLdMJ6BJXqiAvu75OOhG3iJuNDfvMsUEPM4
	 P4TjNBAhuDnsSrUzziwJzNO/ndkuKt2IMnkeAgp2IOP49uge307NFJz0OG8AUENiOfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="1/jUG5DH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D043606A327;
	Wed, 16 Dec 2026 15:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1/jUG5DH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B800F1F00936;
	Wed, 16 Dec 2026 15:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434944;
	bh=ibueuo5ouBBmDEMkICmrDYAvxpMJ0TD2TLxwQNZXCUE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1/jUG5DH9iJVA6ZOg1SAclwEUh7dUVKwTnb8xhXeRbh9UnNMr37w3tmQ9WlsiwI+Y
	 5NuogZwgzQg6P+MIgGwqjcqQFFZt9Pdh//tANIFoVx2uOp3nCYZSrUYxhYIKiqCVI0
	 HKCA3JemPaQJw8B4IxFNlXSYdvgryn1bvitdDkbE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>
Subject: [PATCH 7.3 0523/1124] wifi: iwlwifi: mvm: dont send LARI_CONFIG_CHANGE to old FW
Date: Wed, 16 Dec 2026 15:44:24 +0100
Message-ID: <20261216145355.583572107@linuxfoundation.org>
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

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

commit b1d515352b88395fa7401468e1a60087d55359ff upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/wireless/intel/iwlwifi/mvm/fw.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
@@ -1553,6 +1553,9 @@ static void iwl_mvm_lari_cfg(struct iwl_
 	size_t cmd_size;
 	int ret;
 
+	if (mvm->fw->ucode_ver < 26)
+		return;
+
 	/*
 	 * LARI_CONFIG_CHANGE triggers a profile update, so send
 	 * LARI_CONFIG_EXTENSION first to make sure its data is applied


