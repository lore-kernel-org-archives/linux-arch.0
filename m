Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796691901;
	b=YgoKq3md3gU4sdUy6guhjiFmGCnNnUBWwjbZ+Y0u89xSOTuY3MqD/0g5uM6j79Z8Gyl/
	 yTRRdi6gWK2XbMAGSJdX8uWWZ+FNF+43wVqD263Iw8Lu59VId5DN41H/X6plsYuX+ZYai
	 P0qSvQCkFCu9xV4nctxOZRTOvmggSomEZB2WvO4ZPZcneT/pNCggKSjSQUF5RfkAmS82T
	 4Pjt7MqaJrzr+Xx3+cVz3T2MDgf84KeVqf84Q5NmMjdCB0QmUZyVgUshU3HX28WiTxusd
	 EiJ0I19Z6EoC2FF/expXnoKuSTdOFQR4ahBvhxYhww3H5H9ViPunnDiGAr/cMS9EdmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc;
	bh=r4asjOSG6wS9cGd201f1B6QK9qwC8uy3Q6uez2R5u0U=;
	b=3fEF9ob80fcBux3b9tCTMrHuMbPeOWs1fm1kCU4y4LFrWT906SOhtOZWrU83ZoGHrMJD
	 DQQOxJuU7Bs1WVK9vPjX1nKchABOVgitCXIgh8kH+iZ8q6yqa0/V2hBuJ0JVX89jluNmn
	 f2IRrzg7qyVufY3KEOAD/Gluel1YM/XTGfcMzg95Y4ECpZBWGSvUsvqNGyF0VEsL5KrbD
	 VOr13niy4mLoy8vjMsiWMxUxGJLtQqHESXXMDw/kZIPepCoOv3MAIeNj9ylM9Jn7twdwb
	 tswqCV11ZcdfERRZtbzMKiXR7YWzIoojt917UYyCUxDBjZM36woxDDih0OGgdrmiA+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=caRaIn+U;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=rzLZX3Dj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E303060A3803;
	Tue,  8 Dec 2026 01:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E303060A3803
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=caRaIn+U;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=rzLZX3Dj
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7LlFaZ1938996;
	Tue, 8 Dec 2026 01:04:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=corp-2026-11-19; bh=r4asjOSG6wS9cGd2
	01f1B6QK9qwC8uy3Q6uez2R5u0U=; b=caRaIn+UFpMo3JzRaO3kVBqVkhBZJcCG
	RRTP+dlxi3IRGUEfiU5SvouCObAOvh7e7jvaex26m9XiDGQUf3I5QkUdzohVDYee
	1aNgbErGhMSKe9RjPrkymfVO8o3okmjBujCE1tqxzCfJRORca4U24YlqNWeV9nZw
	e/VeSmRjzet0G4oDBEkBkWoGOMOktvRzrNyI6Uy5UxHVSjvszHJQOfewfv8hAxkp
	X351tasy35y3vnUjPeklo1bqrAYMfK7FntJqB+2owPrava0+2stVZArQ1otTTCqE
	gkuEwu36zoTSpNBgxjEfuTl4/Zt5ZY3TR6hmicdHxuTOawFd9+ON6Q==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcanakxah-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Tue, 08 Dec 2026 01:04:15 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B80NQne3142283;
	Tue, 8 Dec 2026 01:04:14 GMT
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012049.outbound.protection.outlook.com [40.107.200.49])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4je7aarx9n-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Tue, 08 Dec 2026 01:04:14 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v4EWhr+fyuG6/dKyDRz2roQJhXhAlkenGEUPiaTPbjYLqg89qW43/JdssQJ7JnH3I8nFS/hR+454+sZSNorE5HL4IGz23DA0npF6nyvr1R/mtuQw8FicTIZVtXmHdRkaqSYi9/x2yi7soKtGkrsG+Uah8mabacOJ5IAn/T7nTh6rKlOhyJOwFbiGb5t4VNzTIArJti41Gmu8FYKdEFYE1dNUhEiGcqpzyzkrc078TPmRigQgIWlHqstEpTHzNOAjdeDUTSCw4XKg0nTkGwLNm6OX8bWMOH/o7OWlp3RYhFq+9xFfkz9Pyzn9Bq0ZML/HZlkAKY7igJaIfRK6b6EhUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r4asjOSG6wS9cGd201f1B6QK9qwC8uy3Q6uez2R5u0U=;
 b=I2AFB7UL80aJJpdahmGQ9dGuN9/v+eFR7TIF4ALfSYhs0lRGPKTPF5G0y+wKXI0KX325lMeezSdsonWrl/uVySR5YlZZ7Y9YiEjEJRXxCDhdxgvs3lWKwFQI+tFPnYH/hL3X1WWhvkrCwsDjf6hudsLNHJNsgE3QnZPJEXebe/Nh1BA66tduMIEPCtm4s4ShHo3jtJIy1TXrZtJyeXJlCu4+mdpYePbIXfj8WnQtU+QMopXwFo5F2J/z3mQMyDKHo6Bd9htP5WtkoiQ7M31qdavJ0sbiEcVd5shHTGcH32mjeQfs7I0LyCNtPkb3HGCGmWBXnGrYcc83JCmizFPA4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r4asjOSG6wS9cGd201f1B6QK9qwC8uy3Q6uez2R5u0U=;
 b=rzLZX3Djgx5sZRhOGCWMO+kaD8wBQkN2dgwgnOjT77f1ZKa9LC2GDgqqgIPu1DayXhw+jo2dn3CGqWOkbih6ofCzBTMAcUYf/O+bBsgMgDQ1+cFZgdRMMz7NZIszYa8ry6SKHCEoeHtiR/0i/qZnz4vwfygarIyo8CsyuXTR+s0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by DM4PR10MB6743.namprd10.prod.outlook.com (2603:10b6:8:10d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 8 Dec
 2026 01:04:03 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 01:04:03 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: bpf@vger.kernel.org, linux-arch@vger.kernel.org,
        linux-debuggers@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-kselftest@vger.kernel.org, linux-modules@vger.kernel.org
Cc: Aaron Tomlin <atomlin@atomlin.com>, Alexei Starovoitov <ast@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Andrii Nakryiko <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Daniel Gomez <da.gomez@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Luis Chamberlain <mcgrof@kernel.org>,
        Martin KaFai Lau <martin.lau@linux.dev>,
        Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
        Petr Pavlu <petr.pavlu@suse.com>, Randy Dunlap <rdunlap@infradead.org>,
        Sami Tolvanen <samitolvanen@google.com>, Shuah Khan <shuah@kernel.org>,
        Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
        Stephen Brennan <stephen.s.brennan@oracle.com>,
        Yonghong Song <yonghong.song@linux.dev>
Subject: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module BTF
Date: Mon,  7 Dec 2026 17:03:38 -0800
Message-ID: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
X-Mailer: git-send-email 2.52.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH7P220CA0106.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:32d::7) To SN6PR10MB2557.namprd10.prod.outlook.com
 (2603:10b6:805:3f::22)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|DM4PR10MB6743:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f1045be-f4ee-44d8-3ccd-08df54c72651
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|10067099003|261026140227099003|261021123027099003|56012099006|261102123227099003|261021121427099003|261009223027099003|261009221227099003|261022075727099003|5023799004|261028144727099003|261022105027099003|261026121527099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	Py20Wg24j2VK7jrgx+/vYT4SkivLjIG6O7CrqG7g3K+j3tdlOPQ+bY6PKUTTjr35wxMiAd2yMC0dCcw/kTfj168e3k72FZBSlXZihjT6IRHJx2L998yVm9D7K86r6r5qdH58tMap78eXaQ+cD+onx1QanAYpHuckvL42MNEWw59IdXNJT76FzLsPWdoLO1xerBqDO2BSNGPwE2a9H10tcJwvC45LVKPUUV8SxVVbtu7IP9D6NpuaVNMd0ebGLhizIftc2I2GJmQphTpqLvA2I2HzygqUO1ZdZx4AoQMzOIMFZslrOhunVn6iTfXP5RR8TPawHaJKmi7xkCAv0ekjGJododeS0mroY1hd7RaxWin7dJaZr9edDQyENEnw+C36XG6eFCPGxT4HiIOBoQJZ8SzBUKb/AI0Wybv9Qp7KnLrSNYkieKff3TkxJhl6KXxWyykoo7vogttwLf5fFwJnQ+DHk/KwsArJCAIeY6/sRsUO4633pKpw4Evq/mLBperWOyAa3ZhQcNBRL8DKqJl3gHTsSJiU3Wc7vHkxLUS+iw4m4U/G+zOIZRLrQA5/s70RmvHm7hiU97+Mkr3Qb3MokmkS5Y2013PTgVeiG8fzs9p0lOmTLzhqSaMkDVnSy6KN
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(10067099003)(261026140227099003)(261021123027099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(261009221227099003)(261022075727099003)(5023799004)(261028144727099003)(261022105027099003)(261026121527099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Ll3GLwq6BSGqN/alQ4DWLxrdYSyhpfW0m/YbE256X0HBI3yA/Ch7k4tVBnRY?=
 =?us-ascii?Q?JbYU+J2Rlc+q7MBLhj4K4VUO39j8AztiaWBkjl3q2UBDTD1FwYKZK2VQhYQ0?=
 =?us-ascii?Q?YnV89BP4hT1nLHMJjEFOCKCUO+z8P+vLBk3G2qq44lPyfAydkb1ZNuoFkqow?=
 =?us-ascii?Q?hsL7nXzBPoYoQ/QB3LIker4ePsvsPiZFNwB1gghziqkkGKHFix8GaYOsmFQI?=
 =?us-ascii?Q?cZ2w2E7H65ZN62Mc7r8gofP4XSQneJW+mRl0B8heUClyLteI6ztvSYZolKVl?=
 =?us-ascii?Q?ms76Tmfi42E33IqndTWeNPThHEvCUkfihlbeVoAXJN+26TgkAStwY8qeRNiq?=
 =?us-ascii?Q?BbNS1CzfOPObWmro9QL6UO9NYk/qKIu/fLPyYHT9HvUglhTCmNcMIRtV4BZ1?=
 =?us-ascii?Q?Wsyg1W96iAmZPd4xR6rLdmhSXkXwFLAwGfzbpFO5+m2wktQoRmU0ZNzW2Msz?=
 =?us-ascii?Q?Yopzc8pUidlzde3mx+Yu3T5WGvCfxJ8RbJUzaWVDAZ2Uz/Ua+A2d1H20Sc5j?=
 =?us-ascii?Q?JxMqxhBhDSEH1G59IhiufeLieosCoDVqIHPPYK+GZBPjMezcyGOV6AREG7jH?=
 =?us-ascii?Q?74A4DZFGAhU+kVm4Tx1nHc7ksC8hy00jzYN5c8IZjKgvumQN/RUsd8R8zMtB?=
 =?us-ascii?Q?YSntHvW1InOIVDpN8g0NGS7yKxzuEZaLDTB0wmOw7biC+oAhFkmVVVrEIB69?=
 =?us-ascii?Q?AXDpvPFYggTz0FNKbTakspL26BCVRoOsGvukgaKEkX1ygyq0wlb29vOLxpw1?=
 =?us-ascii?Q?G1FU6aK0uatn+DxGwieEqDGCrATblqpULuOgVJKtzLFbU/R1oI/QgOoCR/U9?=
 =?us-ascii?Q?2JdsErEolL5jz3xeakW7t9qft7Pbgf3tjyMEErXXR76qhIObkNXrUyD4XxbT?=
 =?us-ascii?Q?qN/E5KauI359tqE9efd7VGy4gc+szZvdXt+fMxzJU75eSTq65q73AZwxSe8a?=
 =?us-ascii?Q?UxlZnFkxkcQegDzmFdHU31kBSD72ut9ELO1UYxsA2htXdwSKoqXPgZuDBWSL?=
 =?us-ascii?Q?hW9qnCDDpUJbFHSj2WpldZcsCG1vj4tKyNqXHAx91fqADC9VDmkiQqBp/xgF?=
 =?us-ascii?Q?7qrPIvI3vfbAwXxGtaG0rG3eSUH/t6x0KTNR71nrggOXs6WBeCyZLEAYWmNs?=
 =?us-ascii?Q?NfTvxv5VDAGtw1XdeUwOkf/qXf+ZAqWQWrgCFrqwUlDfQXGiioU4IjsvyK+e?=
 =?us-ascii?Q?lLc7VoYlHNCqYIoRPuTImEoxecfwLSkCU5WQgCh29ccL0oMV0UxK4qHOJOuN?=
 =?us-ascii?Q?NPj1ZI3FmZDVklQ87HIyZQi1WrKmTFxn4otMTwgmx6rSkKBcGSTIsrzRn8me?=
 =?us-ascii?Q?LKecRLw4qoB8QIrEvYIbfPvE/vuv8hqUO67dpmMk3zt6R1IDwfTZE4ycaj5t?=
 =?us-ascii?Q?Yg5+GBc/y7Myk9edWCe9p7v7/zg3nhZkif4AicMvWc6/S6LnJuvERa+q7v3J?=
 =?us-ascii?Q?ISljl5ARyysQrswYYBMjmj2sjUYGfz2r9qOb82jJgK4/C4ounaWSG/DpDEQG?=
 =?us-ascii?Q?zwg4onvr8+BIL741cpW42T9FZJHXVTsNuSYuRFKyDDfm6A2lSQAC8E+Ad7Ph?=
 =?us-ascii?Q?tSwP6N+9JfvflRWR1NKTpSXLroLAw/LphlVyM/uOK7WhG5qd6NaCdMt0nUTq?=
 =?us-ascii?Q?stQxwewhv1Ekaho/3tIB6Qna9h9O1wlKB+eNDAMM5wKhCbCKlXzPNYLV7Oyq?=
 =?us-ascii?Q?N6i/oU5VloN0xr+Lf2Hab8t5sRb/dlZYiQn074CLkT+6bj5hHMeyO6oeMkME?=
 =?us-ascii?Q?PsoQnUcCRMXX4eR9/tJZBPBnU7cobbI=3D?=
X-Exchange-RoutingPolicyChecked:
	YyfJq1M2/wqYk8Ht2C6ATJ3+9wPcMYUBnowzTYzt0iwBxcRjrMeqfnxZr+lxqre5AAdC12locI0MZypNk3xSGG/IP2fc+4QG2Ej1ltA4PBts8aItoUfucPtvZUzwcmG8ow/oK4jmRFE66Q1VclQ2XELWi6i5SwzM3ywbtjud/wiYriQihXg6hWCxCMHyBQAsbaYQOVpGp7CzCbxDVwcXR45ixmtwOVXlyJ0Gh2aS2u4vJeAuNXCHa9GM/mWA+twaGgJqndwGIZdMimMRaIWsOhInpc0R6DuP3Bp0akAalpBSTP3mbTi3AjZpxjYJViNwaFM1u+EQbV/glYur42xSzw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	kHvsaZQNyikqzCM8X6mjKlsLDSnhn/8Ho5kct5SXNRd3YORHORXlErL1h+1WPubhX9M2KO5/TblcoZdTqe5kPdAyZe9mKtEOfjgdfl88Rwgv0fgwyOxdvqXF3dnUdb5PW9AZdGJwxaMUU28OOR5lwnanRWpl+Zx+zPdW+DvtH9qytPMItThzyR454N8t0DqrL5kygcQSEsH1+FSE4F3bvaDIiaBhb54v/9EdCk5RXNbSGZNPwbXB2Nw4Jf8DpiVdCM4gZ6fu5+nA1A8vCrzHGZL8GNP2b33qgqT5VuHFxXpvX4bCas+kVyqo8l7oU4v28pDwjljm1tM+DDxWKmU73tp62Qjl5TX8zE8w5dxLSUKnuq9UvrgkxhlSwu8QaBRRr6iqHcdAClIYBm0G0uR+CbZoSw1yrJ3pMP4B2CHN1FSYV3Nex/YwlebCZybGQBFVtn+JrvXtVH2Nxrt7r/j0/SF+qkd3DAc33WG4tBS9eHRs0C5lgHvhJ3aaxzaf9TT3g1iJ9QSLw8JwdZ+ag3AgvNPuYDA/M/hvT7qXGiEh6WDb4CzrL6ZFTeLkTNKDVwKIEz+euB1QWE4LU1lWxVgPD7Lgz+moBtpuFpMs7szeHz4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f1045be-f4ee-44d8-3ccd-08df54c72651
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:04:03.0191
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2Tm/b8bqj5iN7GLuFKdBot+rNzCWc2nQB36sV+0J9cv0wCNKAAOwWEM4MPOs8fRbnvatnA/sdSxh7wWvMofaceccRIhIPC0jzt87rEQCOT0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6743
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxlogscore=999 spamscore=0 malwarescore=0 mlxscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080004
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwMyBTYWx0ZWRfX89sSrSB/xXvB
 GDEnAOvY/NEt+9+mMdF4P4qw+ZIKGWWEyrJrJ8sfVuOVkqjB/IrAIwEdyh7ynEeuHZnHxf+voOh
 B029kL9XDTKSjM4wsXEys+W8qIHlJZO61xBW0NPOECvw270cRvCh
X-Proofpoint-GUID: hDmybovoJNZcv3qiDETCewHsjrWPKjJ3
X-Authority-Analysis: v=2.4 cv=P/uvFSAu c=1 sm=1 tr=0 ts=6b17578f cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=VwQbUJbxAAAA:8 a=yPCof4ZbAAAA:8 a=NEAV23lmAAAA:8
 a=UXIAUNObAAAA:8 a=Zwj9PYTxAAAA:20 a=tIPHExiKPrL0BZpWpeAA:9
 a=a1s67YnXd6TbAZZNj1wK:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: hDmybovoJNZcv3qiDETCewHsjrWPKjJ3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwMyBTYWx0ZWRfX59eR76yHPNkS
 +sxZafh8Ayg07+y4zu/DWDff+4KTpLj/Uqbrrjyl4+VsCMNmSSudX6uukTMwWfCQ6GP/bZEEhUd
 OE3sFREvGibkGiq7nBBYbLCdpjHlxQUomnEmZ/OnZdFEo2jwtXMjZTK8nRkeFyFyzBK7qdUnjxF
 n515NIbyC624lV0NxPZjN4Yl0YCQAALvYZz9tmqRfvLkOrPaFtqPdOGWgsFydNhKmUysfiDqSxt
 fbR8uCT8rrSltQjS7rDTGoTLSyXftB3jwAbMyb+kgN8pllDLUcPh3F6tB5X61blLMe481P6M3kp
 0tcjVJCzXE9119YuQN//s7wGhrDufsWjgsUoxAQTSoznWoii5i7ufZkPKVj6+AiTdaoSKbvX5hw
 8T+HH9Qf3qO9ZhwJnMnkX7IlwPl0+0NyDLWXD9ziz50zEjJYfhRkYW30sDRO+99OihA+05glbTn
 uxokDLS+NReAfpxcQ4A==

Hello all,

This patch series adds VAR and DATASEC entries for global variables into
the kernel's BTF (and module BTF). The intended consumers of this data
are debuggers like drgn. With this patch series, my development branch
of drgn can debug a kernel without any DWARF debuginfo, instead relying
on kallsyms, BTF, frame pointers, and (on x86_64) ORC. This is a very
useful capability for production diagnostics.

Since this extra BTF data is not expected to be frequently used, we need
a way to have it enabled without costing much system memory. We use the
same tristate approach as was introduced for BTF inline call site info:
a new "vmlinux.global" sysfs file is created. The data itself can be
built-in, or built as a module which is loaded on demand.

The series is based on bpf-next, but the last patch and the kallsyms patch
will need broader review. If it's okay with those maintainers, it seems
easiest to merge things through the bpf-next tree. But I don't want to get
the cart ahead of the horse there ;)

Implementation:

This is possible thanks to the "global_var" feature of pahole. More or
less, we just enable "global_var" in pahole, and partition out the newly
added data in resolve_btfids, just like we do for inline function data.
Of course, there are a few hurdles to overcome:

1. Pahole may generate duplicate variables, due to "weak" and "strong"
   symbol definitions. This violates BTF validation rules in the kernel.
   We resolve this in the series by adding VAR and DATASEC deduplication
   in libbpf. Since btf__dedup() is called in resolve_btfids, the
   deduplication happens even though pahole doesn't have these changes
   yet.

2. Pahole may generate overlapping variables, due to constant aliasing
   (i.e. two constants with the same value sharing memory). This also
   breaks BTF validation. We resolve this by allowing VARs to overlap in
   sections whose names begin with ".ro".

3. During vmlinux linking, some rodata variable offsets change as the
   kallsyms resizes. We resolve this by ensuring kallsyms is at the end
   of the .rodata section. Since DATASECs encode variable offsets from
   the beginning of the section, this ensures no offsets are affected.

4. As of the latest pahole (v1.32), there is are two bugs in global_var
   generation, which manifested in testing:
   a. Some variables are wrongly assigned to an incorrect section (e.g.
      .debug_info). This is fixed in [1], which has already been merged
      but is not released.
   b. Some static globals are optimized by clang to eliminate unused
      fields within them. They are described by a DWARF composite
      location d escription. Since BTF cannot represent variables
      optimized thusly, pahole should not emit them, but it currently
      does. I have a patch in review to filter them out at [6].
   Item (a) may not be relevant for smaller kernels, and (b) was only
   encountered on clang, not gcc. So I think it is worth keeping the
   minimum required pahole version for CONFIG_DEBUG_INFO_BTF_GLOBAL at
   1.28, but recommend 1.33 or later for best results.

Similar Work:

 -> At Oracle we've been using Compact Type Format (CTF) to enable
    similar runtime debugging capabilities in drgn. So drgn already has
    a lot of the improvements necessary to use CTF/BTF upstream, see [4]
    which tracks this.

 -> In the recent makedumpfile v1.8.0 release [5], BTF & kallsyms are
    now used to find variables & type offsets. This allows custom
    extension logic that can use the kernel data structures to implement
    more fine-grained inclusion & exclusion rules. In this case,
    makedumpfile simply hard-codes the association between a global
    variable's name and it's type, so it doesn't rely on this series. I
    just share it to demonstrate the utility of BTF in the debugging
    world.

Data Size:

The obvious question is, what is the memory cost? To provide some data
on this, I pulled down the latest Fedora x86_64 kernel config (7.4-rc5),
and used it to build this tree with BTF_GLOBAL=y,n,m to compare. The
highlights are:

- vmlinux global variables take 2.1 MiB, compared 6.8 MiB of base BTF.
  Incidentally, a point of comparison is .BTF.inline, which weighs
  11.6 MiB for vmlinux.

- For modules, the data are more varied. Overall, 7.6 MiB of global
  variable BTF is added to the set of all enabled modules in this
  config, which is a 7.9% increase. But those increases are unevenly
  distributed. Some modules previously had very little BTF, but they
  declare hundreds of variables and thus they get a large relative
  increase in BTF size.  Other large modules (e.g. xfs, amdgpu) have
  large relative & absolute increases, mainly due to extensive use of
  tracepoints. The vast majority of modules have <4KiB of global
  variable BTF, as can be seen in the histogram below.

Metric                        GLOBALS=n  GLOBALS=m  GLOBALS=y
----------------------------  ---------  ---------  ---------
Modules listed                     5131       5132       5131
Modules with .BTF                  5131       5132       5131
vmlinux .BTF bytes              7113810    7114042    7113907
vmlinux .BTF VARs                   456        456        456
vmlinux .BTF DATASECs                 1          1          1
vmlinux .BTF.global bytes             0    2187844    2187801
vmlinux .BTF.global VARs              0      39823      39822
vmlinux .BTF.global DATASECs          0         12         12
Modules .BTF bytes            101810909  101810977  101810909
Modules .BTF VARs                    50         50         50
Modules .BTF DATASECs                28         28         28
Modules .BTF.global bytes             0    8012050    8012050
Modules .BTF.global VARs              0     143676     143676
Modules .BTF.global DATASECs          0      23103      23103
Total BTF bytes               108924719  119124913  119124667
Total byte delta vs n                 0   10200194   10199948

Top 10 modules by relative globals size (global bytes / .BTF bytes)
Module                                   BTF bytes  Global bytes  Global/BTF  Global VARs  DATASECs
---------------------------------------  ---------  ------------  ----------  -----------  --------
fs/nls/nls_cp949.ko                            261          9837    3768.97%          277         4
fs/nls/nls_cp936.ko                            261          8402    3219.16%          236         4
fs/nls/nls_cp950.ko                            261          6897    2642.53%          193         4
fs/nls/nls_cp932.ko                            297          5429    1827.95%          151         4
lib/test_lockup.ko                             410          5679    1385.12%          115         6
lib/crypto/tests/chacha20poly1305_kunit.ko    2206         26390    1196.28%          642         4
drivers/gpu/drm/tests/drm_kunit_edid.ko         68           797    1172.06%           11         3
crypto/cast_common.ko                           32           339    1059.38%            6         3
drivers/pinctrl/intel/pinctrl-broxton.ko       762          7554     991.34%          150         4
drivers/pinctrl/intel/pinctrl-geminilake.ko    378          3602     952.91%           70         4

Top 10 modules by absolute globals size
Module                                BTF bytes  Global bytes  Global/BTF  Global VARs  DATASECs
------------------------------------  ---------  ------------  ----------  -----------  --------
fs/xfs/xfs.ko                            631729        385453      61.02%         6199        11
drivers/gpu/drm/amd/amdgpu/amdgpu.ko    3412284        237201       6.95%         4341        12
fs/ocfs2/ocfs2.ko                        222335        137012      61.62%         2104         9
drivers/gpu/drm/xe/xe.ko                 638463        120880      18.93%         2320        11
net/wireless/cfg80211.ko                 358937        115199      32.09%         1858        11
net/rxrpc/rxrpc.ko                       109418        104152      95.19%         1658        13
drivers/gpu/drm/i915/i915.ko             610424        103705      16.99%         2070        12
drivers/infiniband/hw/hfi1/hfi1.ko       239413         94427      39.44%         1590        10
fs/smb/client/cifs.ko                    203533         88613      43.54%         1416        13
arch/x86/kvm/kvm.ko                      221733         83729      37.76%         1429        15


Steps to try this out:

 - Build pahole's master branch [1].
 - Build the kernel with CONFIG_DEBUG_INFO_BTF=y or m, and ensure that
   you use "make PAHOLE=path/to/pahole" during the build.
 - Build the drgn BTF branch [2] following the upstream documentation[3]
   (you'll need libbpf headers, in addition to the documented dependencies).
 - Boot the kernel and run drgn: "python -m drgn -k --btf".
   - You can run scripts from the "contrib/" directory to see examples
     of drgn doing real work using the BTF data.
   - Use "--log-level=debug" if you want to verify drgn is not using
     DWARF debuginfo.

References:

[1]: Patch series fixing DATASEC assignment in pahole:
     https://lore.kernel.org/dwarves/20261130184641.84850-1-stephen.s.brennan@oracle.com/T/#t
     This is already merged.

[2]: Drgn with BTF support:
     Pull Request: https://github.com/osandov/drgn/pull/625
     Git:          git clone -b btf https://github.com/brenns10/drgn

[3]: https://drgn.readthedocs.io/en/latest/installation.html#from-source

[4]: DWARFless debugging: https://github.com/osandov/drgn/issues/176
[5]: makedumpfile v1.8.0: https://github.com/makedumpfile/makedumpfile/releases/tag/1.8.0

[6]: Patch skipping variables with compound location descriptions in pahole:
     https://lore.kernel.org/dwarves/20261207234944.2423696-1-stephen.s.brennan@oracle.com/T/#u

Stephen Brennan (6):
  libbpf: Deduplicate VARs, respecting DECL_TAG
  libbpf: Deduplicate DATASEC var_secinfo entries
  bpf: allow var overlap in read-only data sections
  resolve_btfids: Split global variables into a separate BTF file
  kallsyms: Place generated rodata after other read-only variables
  kbuild, btf: Add global variable BTF as a tristate

 .gitignore                                    |   1 +
 Documentation/bpf/btf.rst                     |  29 +-
 Makefile                                      |   1 +
 include/asm-generic/vmlinux.lds.h             |  32 +-
 include/linux/btf.h                           |   4 +-
 include/linux/module.h                        |   4 +
 kernel/bpf/Makefile                           |   1 +
 kernel/bpf/btf.c                              | 283 +++++++++++-------
 kernel/bpf/btf_vmlinux_global.c               |  28 ++
 kernel/module/main.c                          |   7 +
 lib/Kconfig.debug                             |  15 +
 scripts/Makefile.btf                          |   9 +-
 scripts/Makefile.modfinal                     |   6 +
 scripts/gen-btf.sh                            |  58 ++--
 scripts/kallsyms.c                            |   2 +-
 scripts/link-vmlinux.sh                       |  11 +-
 scripts/package/kernel.spec                   |   4 +-
 tools/bpf/resolve_btfids/btf_colors.c         |  30 +-
 tools/bpf/resolve_btfids/btf_colors.h         |   4 +-
 tools/bpf/resolve_btfids/main.c               |  83 ++++-
 tools/lib/bpf/btf.c                           | 262 +++++++++++++++-
 tools/testing/selftests/bpf/config            |   1 +
 tools/testing/selftests/bpf/prog_tests/btf.c  | 159 +++++++++-
 .../selftests/bpf/prog_tests/btf_sysfs.c      |  63 ++--
 24 files changed, 908 insertions(+), 189 deletions(-)
 create mode 100644 kernel/bpf/btf_vmlinux_global.c


base-commit: f7d8db28387ba2732c541caae20b5362b7dd5b7c
-- 
2.52.0

